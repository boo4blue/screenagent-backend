#!/usr/bin/env python3
"""Screen Agent backend for the ScreenAgent Android app.

Package: com.freebuff.screenagent (version 1.0)
API implemented for the app:
    GET  /health
    POST /api/agent/step
    POST /api/agent/cancel

The app is an ordinary JSON HTTP client (HttpURLConnection, no streaming).
This server receives the app's screenshot + accessibility observation, asks an
OpenRouter vision model for the next action, validates that action against the
same rules the app uses, and returns it in the exact schema the app expects.

Only the Python standard library is used, so it runs in Termux on a phone.
"""

from __future__ import annotations

import errno
import hmac
import json
import logging
import math
import os
import re
import secrets
import socket
import stat
import sys
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
from dataclasses import dataclass
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from typing import Any, Dict, List, Optional, Tuple

import selffix

VERSION = "1.0.0"

DEFAULT_OPENROUTER_BASE = "https://openrouter.ai/api/v1"
DEFAULT_MODEL = "openai/gpt-6.2-sol"
DEFAULT_HOST = "127.0.0.1"
DEFAULT_PORT = 8766
DEFAULT_MAX_STEPS = 0             # 0 = no step limit (run until done, stop, or time limit)
MAX_STEPS_CAP = 1_000_000
MAX_TASK_STEPS = 10_000
MODES = ("ask", "task", "auto")
INTENTS = ("question", "task", "both")
DEFAULT_TIME_LIMIT = 0.0          # seconds, 0 = no time limit
STEP_DEADLINE_SECONDS = 66.0      # the app's read timeout for /api/agent/step is 75 s
MAX_ATTEMPTS = 2                  # 1 answer + 1 repair attempt
MAX_UPSTREAM_RESPONSE_BYTES = 1_000_000
MAX_MESSAGES_KEPT = 8
MAX_ACTIONS_KEPT = 12
MAX_ELEMENTS_KEPT = 140           # the app also caps elements at 140
USER_AGENT = "ScreenAgentBackend/" + VERSION

LOG = logging.getLogger("screenagent")


# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------

class ConfigError(Exception):
    pass


def load_env_file(path: str, environ: Dict[str, str]) -> None:
    """Load KEY=VALUE lines into environ. Existing environment wins."""
    if not path or not os.path.isfile(path):
        return
    try:
        with open(path, "r", encoding="utf-8") as fh:
            lines = fh.read().splitlines()
    except OSError as exc:
        LOG.warning("Could not read env file %s: %s", path, exc)
        return
    for raw in lines:
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        if line.startswith("export "):
            line = line[7:].strip()
        if "=" not in line:
            continue
        key, value = line.split("=", 1)
        key = key.strip()
        value = value.strip()
        if len(value) >= 2 and value[0] == value[-1] and value[0] in ("'", '"'):
            value = value[1:-1]
        if key and key not in environ:
            environ[key] = value


def _env_str(environ: Dict[str, str], name: str, default: str = "") -> str:
    value = environ.get(name)
    if value is None:
        return default
    return value.strip()


def _env_int(environ: Dict[str, str], name: str, default: int,
             lo: Optional[int] = None, hi: Optional[int] = None) -> int:
    raw = environ.get(name)
    if raw is None or str(raw).strip() == "":
        return default
    try:
        value = int(str(raw).strip())
    except ValueError:
        raise ConfigError("%s must be an integer (got %r)." % (name, raw))
    if lo is not None and value < lo:
        raise ConfigError("%s must be at least %d (got %d)." % (name, lo, value))
    if hi is not None and value > hi:
        raise ConfigError("%s must be at most %d (got %d)." % (name, hi, value))
    return value


def _env_float(environ: Dict[str, str], name: str, default: Optional[float],
               lo: Optional[float] = None, hi: Optional[float] = None) -> Optional[float]:
    raw = environ.get(name)
    if raw is None or str(raw).strip() == "":
        return default
    try:
        value = float(str(raw).strip())
    except ValueError:
        raise ConfigError("%s must be a number (got %r)." % (name, raw))
    if not math.isfinite(value):
        raise ConfigError("%s must be a finite number." % name)
    if lo is not None and value < lo:
        raise ConfigError("%s must be at least %s (got %s)." % (name, lo, value))
    if hi is not None and value > hi:
        raise ConfigError("%s must be at most %s (got %s)." % (name, hi, value))
    return value


@dataclass
class Config:
    api_key: str = ""
    model: str = DEFAULT_MODEL
    base_url: str = DEFAULT_OPENROUTER_BASE
    request_timeout: float = 55.0
    max_tokens: int = 4096
    temperature: Optional[float] = None
    reasoning_effort: str = ""
    referer: str = ""
    app_title: str = ""
    host: str = DEFAULT_HOST
    port: int = DEFAULT_PORT
    api_token: str = ""
    max_steps: int = DEFAULT_MAX_STEPS
    time_limit: float = DEFAULT_TIME_LIMIT
    max_body_bytes: int = 4_000_000
    model_check_ttl: float = 3600.0
    model_check_fail_ttl: float = 30.0
    model_check_timeout: float = 4.0
    task_ttl: float = 1800.0
    log_level: str = "INFO"
    env_file: str = ""
    coding_model: str = ""
    self_fix: bool = True

    @classmethod
    def from_env(cls, environ: Optional[Dict[str, str]] = None,
                 base_dir: Optional[str] = None) -> "Config":
        environ = dict(os.environ if environ is None else environ)
        base_dir = base_dir or os.path.dirname(os.path.abspath(__file__))
        env_file = environ.get("SCREENAGENT_ENV_FILE") or os.path.join(base_dir, ".env")
        load_env_file(env_file, environ)

        base_url = _env_str(environ, "OPENROUTER_BASE_URL", DEFAULT_OPENROUTER_BASE).rstrip("/")
        parsed = urllib.parse.urlsplit(base_url)
        if parsed.scheme not in ("http", "https") or not parsed.netloc:
            raise ConfigError("OPENROUTER_BASE_URL must be an http:// or https:// URL (got %r)." % base_url)

        model = _env_str(environ, "OPENROUTER_MODEL", DEFAULT_MODEL) or DEFAULT_MODEL
        effort = _env_str(environ, "OPENROUTER_REASONING_EFFORT", "").lower()
        if effort and effort not in ("minimal", "low", "medium", "high"):
            raise ConfigError("OPENROUTER_REASONING_EFFORT must be minimal, low, medium, high or empty.")

        cfg = cls(
            api_key=_env_str(environ, "OPENROUTER_API_KEY", ""),
            model=model,
            base_url=base_url,
            request_timeout=_env_float(environ, "OPENROUTER_TIMEOUT_SECONDS", 55.0, 3.0, 65.0) or 55.0,
            max_tokens=_env_int(environ, "OPENROUTER_MAX_TOKENS", 4096, 128, 64000),
            temperature=_env_float(environ, "OPENROUTER_TEMPERATURE", None, 0.0, 2.0),
            reasoning_effort=effort,
            referer=_env_str(environ, "OPENROUTER_HTTP_REFERER", ""),
            app_title=_env_str(environ, "OPENROUTER_APP_TITLE", "Screen Agent"),
            host=_env_str(environ, "SCREENAGENT_HOST", DEFAULT_HOST) or DEFAULT_HOST,
            port=_env_int(environ, "SCREENAGENT_PORT", DEFAULT_PORT, 1, 65535),
            api_token=_env_str(environ, "SCREENAGENT_API_TOKEN", ""),
            max_steps=_env_int(environ, "SCREENAGENT_MAX_STEPS", DEFAULT_MAX_STEPS, 0, MAX_STEPS_CAP),
            time_limit=_env_float(environ, "SCREENAGENT_TIME_LIMIT_SECONDS", DEFAULT_TIME_LIMIT, 0.0, 604800.0) or 0.0,
            max_body_bytes=_env_int(environ, "SCREENAGENT_MAX_BODY_BYTES", 4_000_000, 200_000, 32_000_000),
            model_check_ttl=_env_float(environ, "SCREENAGENT_MODEL_CHECK_TTL", 3600.0, 0.0, 86400.0) or 3600.0,
            model_check_fail_ttl=_env_float(environ, "SCREENAGENT_MODEL_CHECK_FAIL_TTL", 30.0, 0.0, 3600.0) or 30.0,
            model_check_timeout=_env_float(environ, "SCREENAGENT_MODEL_CHECK_TIMEOUT", 4.0, 1.0, 10.0) or 4.0,
            task_ttl=_env_float(environ, "SCREENAGENT_TASK_TTL", 1800.0, 30.0, 86400.0) or 1800.0,
            log_level=_env_str(environ, "SCREENAGENT_LOG_LEVEL", "INFO").upper() or "INFO",
            env_file=env_file,
            coding_model=_env_str(environ, "OPENROUTER_CODING_MODEL", ""),
            self_fix=_env_str(environ, "SCREENAGENT_SELF_FIX", "on").lower() not in ("off", "0", "false", "no"),
        )
        return cfg


# ---------------------------------------------------------------------------
# Action validation - a port of the app's Actions.validateInternal()
# ---------------------------------------------------------------------------

ACTION_NAMES = frozenset({
    "tap", "doubleTap", "longPress", "typeText", "pressKey",
    "drag", "swipe", "pinch", "scroll", "wait", "see", "done",
})
DIRECTIONS = frozenset({"up", "down", "left", "right"})
RISK_LEVELS = frozenset({"low", "normal", "high"})

# Allowed keys per action, exactly as Actions.allowedKeysFor() returns them.
# ("risk" is accepted on every action and is handled separately.)
ALLOWED_KEYS: Dict[str, frozenset] = {
    "see": frozenset({"action", "risk"}),
    "tap": frozenset({"action", "risk", "x", "y", "target", "count", "intervalMs"}),
    "doubleTap": frozenset({"action", "risk", "x", "y", "target"}),
    "longPress": frozenset({"action", "risk", "x", "y", "target", "ms"}),
    "typeText": frozenset({"action", "risk", "text", "submit"}),
    "pressKey": frozenset({"action", "risk", "key"}),
    "drag": frozenset({"action", "risk", "from", "to", "ms"}),
    "swipe": frozenset({"action", "risk", "direction", "distance", "ms"}),
    "pinch": frozenset({"action", "risk", "center", "scale"}),
    "scroll": frozenset({"action", "risk", "direction", "amount"}),
    "wait": frozenset({"action", "risk", "ms"}),
    "done": frozenset({"action", "risk", "summary"}),
}


class ActionError(ValueError):
    pass


def _is_number(value: Any) -> bool:
    return isinstance(value, (int, float)) and not isinstance(value, bool)


def _trim_number(value: float) -> str:
    if value != round(value) or abs(value) >= 1e15:
        return str(value)
    return str(int(value))


def _require_number(obj: Dict[str, Any], key: str, lo: float, hi: float,
                    label: str, whole: bool = False) -> float:
    if key not in obj or obj[key] is None:
        raise ActionError("%s is required." % label)
    value = obj[key]
    if not _is_number(value):
        raise ActionError("%s must be a number." % label)
    number = float(value)
    if math.isnan(number) or math.isinf(number):
        raise ActionError("%s must be a finite number." % label)
    if whole and number != round(number):
        raise ActionError("%s must be a whole number." % label)
    if number < lo or number > hi:
        raise ActionError("%s must be between %s and %s." % (label, _trim_number(lo), _trim_number(hi)))
    return number


def _check_keys(obj: Dict[str, Any], allowed: frozenset) -> None:
    for key in obj:
        if key not in allowed:
            raise ActionError('Action has an unknown field "%s".' % key)


def _require_direction(obj: Dict[str, Any]) -> None:
    value = obj.get("direction")
    if not isinstance(value, str) or value not in DIRECTIONS:
        raise ActionError('direction must be "up", "down", "left", or "right".')


def _target_or_point(obj: Dict[str, Any], out: Dict[str, Any]) -> None:
    has_x = "x" in obj
    has_y = "y" in obj
    has_target = "target" in obj
    if has_x != has_y:
        raise ActionError("Give both x and y for a coordinate action.")
    if has_target and (has_x or has_y):
        raise ActionError("Use either x and y, or target. Do not use both.")
    if not has_target:
        if not has_x or not has_y:
            raise ActionError("Give x and y, or give target.")
        _require_number(obj, "x", 0, 20000, "x")
        _require_number(obj, "y", 0, 20000, "y")
        out["x"] = obj["x"]
        out["y"] = obj["y"]
        return
    target = obj["target"]
    if not isinstance(target, str):
        raise ActionError("target must be a string.")
    target = target.strip()
    if len(target) < 1 or len(target) > 300:
        raise ActionError("target must be 1 to 300 characters.")
    out["target"] = target


def _point(obj: Dict[str, Any], key: str, label: str) -> Dict[str, Any]:
    value = obj.get(key)
    if not isinstance(value, dict):
        raise ActionError("%s must be an object with x and y." % label)
    _check_keys(value, frozenset({"x", "y"}))
    _require_number(value, "x", 0, 20000, "%s.x" % label)
    _require_number(value, "y", 0, 20000, "%s.y" % label)
    return {"x": value["x"], "y": value["y"]}


def _optional_ms(obj: Dict[str, Any], out: Dict[str, Any], lo: int, hi: int, default: int) -> None:
    if "ms" in obj:
        _require_number(obj, "ms", lo, hi, "ms", whole=True)
        out["ms"] = int(obj["ms"])
    else:
        out["ms"] = default


def validate_action(raw: Any) -> Tuple[Optional[Dict[str, Any]], Optional[str], Optional[str]]:
    """Validate a model action like the app does.

    Returns (clean_action, risk_level, error). clean_action never contains
    "risk"; risk_level is the optional "risk" marker ("low"/"normal"/"high").
    """
    if not isinstance(raw, dict):
        return None, None, "Action must be a JSON object."
    name = raw.get("action")
    if not isinstance(name, str):
        return None, None, "The action field must be a string."
    if name not in ACTION_NAMES:
        short = name if len(name) <= 40 else name[:40] + "..."
        return None, None, 'Unknown action "%s".' % short
    risk_level = None
    try:
        _check_keys(raw, ALLOWED_KEYS[name])
        out: Dict[str, Any] = {"action": name}
        if "risk" in raw:
            value = raw["risk"]
            if not isinstance(value, str) or value not in RISK_LEVELS:
                raise ActionError('risk must be "low", "normal", or "high" when present.')
            risk_level = value

        if name == "see":
            pass
        elif name == "tap":
            _target_or_point(raw, out)
            if "count" in raw:
                _require_number(raw, "count", 1, 1000, "count", whole=True)
                out["count"] = int(raw["count"])
            if "intervalMs" in raw:
                _require_number(raw, "intervalMs", 10, 60000, "intervalMs", whole=True)
                out["intervalMs"] = int(raw["intervalMs"])
        elif name == "doubleTap":
            _target_or_point(raw, out)
        elif name == "longPress":
            _target_or_point(raw, out)
            _optional_ms(raw, out, 100, 10000, 800)
        elif name == "typeText":
            text = raw.get("text")
            if not isinstance(text, str):
                raise ActionError("text must be a string.")
            if len(text) > 2000:
                raise ActionError("text must be 2000 characters or fewer.")
            submit = False
            if "submit" in raw:
                value = raw["submit"]
                if not isinstance(value, bool):
                    raise ActionError("submit must be true or false.")
                submit = value
            if text == "" and not submit:
                raise ActionError("text must not be empty unless submit is true.")
            out["text"] = text
            out["submit"] = submit
        elif name == "pressKey":
            key = raw.get("key")
            if not isinstance(key, str):
                raise ActionError("key must be a string.")
            key = key.strip()
            if len(key) < 1 or len(key) > 24:
                raise ActionError("key must be 1 to 24 characters.")
            out["key"] = key
        elif name == "drag":
            out["from"] = _point(raw, "from", "from")
            out["to"] = _point(raw, "to", "to")
            _optional_ms(raw, out, 100, 10000, 500)
        elif name == "swipe":
            _require_direction(raw)
            _require_number(raw, "distance", 10, 5000, "distance")
            out["direction"] = raw["direction"]
            out["distance"] = raw["distance"]
            _optional_ms(raw, out, 100, 5000, 300)
        elif name == "pinch":
            out["center"] = _point(raw, "center", "center")
            _require_number(raw, "scale", 0.2, 5, "scale")
            out["scale"] = raw["scale"]
        elif name == "scroll":
            _require_direction(raw)
            _require_number(raw, "amount", 20, 5000, "amount")
            out["direction"] = raw["direction"]
            out["amount"] = raw["amount"]
        elif name == "wait":
            _require_number(raw, "ms", 0, 10000, "ms", whole=True)
            out["ms"] = int(raw["ms"])
        elif name == "done":
            summary = raw.get("summary")
            if not isinstance(summary, str):
                raise ActionError("summary must be a string.")
            summary = summary.strip()
            if len(summary) < 1 or len(summary) > 8000:
                raise ActionError("summary must be 1 to 8000 characters.")
            out["summary"] = summary
        else:  # pragma: no cover - guarded by ACTION_NAMES
            raise ActionError("Unknown action.")
        return out, risk_level, None
    except ActionError as exc:
        return None, None, str(exc)


# ---------------------------------------------------------------------------
# Risk assessment (mirrors Risk.assess in the app, plus model hints)
# ---------------------------------------------------------------------------

_RISK_PATTERNS = [
    (re.compile(r"\b(pay|payment|pay now|buy|buy now|purchase|checkout|place\s+order|order\s+now|complete\s+purchase|subscribe|donate|transfer\s+money|send\s+money|withdraw|add\s+payment|billing)\b", re.I),
     "This looks like a payment, purchase, or money transfer."),
    (re.compile(r"\b(delete|remove|erase|wipe|uninstall|factory\s+reset|clear\s+all|discard|trash)\b", re.I),
     "This looks like a deletion or removal."),
    (re.compile(r"\b(change\s+password|reset\s+password|forgot\s+password|delete\s+account|deactivate|close\s+account|log\s+out|logout|sign\s+out|change\s+email|change\s+phone|two[\s-]?factor|2fa|linked\s+account|revoke\s+access|remove\s+device)\b", re.I),
     "This looks like an account or security change."),
    (re.compile(r"\b(submit|apply\s+now|confirm\s+order|register|sign\s+up|create\s+account|book\s+now|reserve|complete\s+form)\b", re.I),
     "This looks like a form submission."),
]


def _add_reason(reasons: List[str], text: str) -> None:
    if text and text not in reasons:
        reasons.append(text)


def assess_risk(action: Dict[str, Any], risk_level: Optional[str],
                model_risk: Optional[Dict[str, Any]]) -> Dict[str, Any]:
    reasons: List[str] = []
    if isinstance(model_risk, dict):
        raw_reasons = model_risk.get("reasons")
        if isinstance(raw_reasons, list):
            for item in raw_reasons[:5]:
                if isinstance(item, str) and item.strip():
                    _add_reason(reasons, item.strip()[:240])
        if model_risk.get("required") is True and not reasons:
            _add_reason(reasons, "The AI model marked this action as needing confirmation.")
    name = action.get("action")
    if risk_level == "high":
        _add_reason(reasons, "The model marked this action as high risk.")
    if name in ("tap", "doubleTap", "longPress"):
        target = action.get("target")
        if isinstance(target, str) and target.strip():
            for pattern, reason in _RISK_PATTERNS:
                if pattern.search(target):
                    _add_reason(reasons, reason)
    if name == "typeText" and action.get("submit") is True:
        _add_reason(reasons, "This action submits or confirms a form.")
    return {"required": bool(reasons), "reasons": reasons}


# ---------------------------------------------------------------------------
# Errors
# ---------------------------------------------------------------------------

class RequestError(Exception):
    def __init__(self, status: int, code: str, message: str):
        super().__init__(message)
        self.status = status
        self.code = code
        self.message = message


class UpstreamError(Exception):
    def __init__(self, status: int, code: str, message: str):
        super().__init__(message)
        self.status = status
        self.code = code
        self.message = message


_SECRET_PATTERNS = [
    (re.compile(r"sk-or-[A-Za-z0-9_\-]+"), "[REDACTED]"),
    (re.compile(r"(?i)\bBearer\s+[A-Za-z0-9._\-]+"), "Bearer [REDACTED]"),
    (re.compile(r"\beyJ[A-Za-z0-9_\-]{8,}\.[A-Za-z0-9_\-]{8,}\.[A-Za-z0-9_\-]{8,}\b"), "[REDACTED]"),
]


def scrub(text: Any, limit: int = 300) -> str:
    out = "" if text is None else str(text)
    for pattern, repl in _SECRET_PATTERNS:
        out = pattern.sub(repl, out)
    out = re.sub(r"\s+", " ", out).strip()
    if len(out) > limit:
        out = out[:limit] + "..."
    return out


# ---------------------------------------------------------------------------
# Request sanitising (the app's request schema, derived from the APK)
# ---------------------------------------------------------------------------

_DATA_URL_RE = re.compile(r"^data:image/(jpeg|jpg|png|webp);base64,")


def _is_image_data_url(value: Any, max_len: int) -> bool:
    return isinstance(value, str) and len(value) <= max_len and bool(_DATA_URL_RE.match(value))


def _clean_str(value: Any, limit: int, default: str = "") -> str:
    if not isinstance(value, str):
        return default
    return value[:limit]


def _clean_number_pair(value: Any, lo: float = -1e9, hi: float = 1e9) -> Optional[float]:
    if not _is_number(value):
        return None
    number = float(value)
    if not math.isfinite(number):
        return None
    return max(lo, min(hi, number))


def sanitize_observation(raw: Any) -> Dict[str, Any]:
    if not isinstance(raw, dict):
        raise RequestError(400, "INVALID_REQUEST", "observation must be an object.")
    screen = raw.get("screen")
    if not isinstance(screen, dict):
        raise RequestError(400, "INVALID_REQUEST", "observation.screen must contain width and height.")
    width = _clean_number_pair(screen.get("width"), 1, 20000)
    height = _clean_number_pair(screen.get("height"), 1, 20000)
    if width is None or height is None:
        raise RequestError(400, "INVALID_REQUEST", "observation.screen must contain width and height.")

    elements: List[Dict[str, Any]] = []
    raw_elements = raw.get("elements")
    if isinstance(raw_elements, list):
        for item in raw_elements:
            if len(elements) >= MAX_ELEMENTS_KEPT:
                break
            if not isinstance(item, dict):
                continue
            bounds = item.get("bounds")
            clean_bounds: Optional[List[float]] = None
            if isinstance(bounds, list) and len(bounds) == 4 and all(_is_number(v) for v in bounds):
                clean_bounds = [float(v) for v in bounds]
            if clean_bounds is None:
                continue
            element: Dict[str, Any] = {}
            if isinstance(item.get("id"), str):
                element["id"] = item["id"][:40]
            if isinstance(item.get("role"), str):
                element["role"] = item["role"][:40]
            if isinstance(item.get("text"), str):
                element["text"] = item["text"][:300]
            if isinstance(item.get("desc"), str):
                element["desc"] = item["desc"][:200]
            if isinstance(item.get("viewId"), str):
                element["viewId"] = item["viewId"][:200]
            element["bounds"] = clean_bounds
            for flag in ("clickable", "editable", "scrollable", "password"):
                if item.get(flag) is True:
                    element[flag] = True
            elements.append(element)

    observation: Dict[str, Any] = {
        "app": _clean_str(raw.get("app"), 120),
        "screen": {"width": width, "height": height},
        "visibleText": _clean_str(raw.get("visibleText"), 6000),
        "note": _clean_str(raw.get("note"), 500),
        "elements": elements,
    }
    screenshot = raw.get("screenshot")
    if screenshot is not None and screenshot != "":
        if not isinstance(screenshot, str) or not re.match(r"^data:image/(jpeg|jpg|png|webp);base64,", screenshot):
            raise RequestError(400, "INVALID_REQUEST", "observation.screenshot must be a base64 image data URL.")
        if len(screenshot) > 3_500_000:
            raise RequestError(413, "PAYLOAD_TOO_LARGE", "The screenshot is too large for the server.")
        observation["screenshot"] = screenshot
    return observation


def _sanitize_messages(raw: Any) -> List[Dict[str, str]]:
    result: List[Dict[str, str]] = []
    if not isinstance(raw, list):
        return result
    for item in raw[-MAX_MESSAGES_KEPT:]:
        if not isinstance(item, dict):
            continue
        role = item.get("role")
        content = item.get("content")
        if role not in ("user", "assistant") or not isinstance(content, str):
            continue
        content = content.strip()
        if not content:
            continue
        result.append({"role": role, "content": content[:4000]})
    return result


def _sanitize_action_log(raw: Any) -> List[Dict[str, Any]]:
    result: List[Dict[str, Any]] = []
    if not isinstance(raw, list):
        return result
    for item in raw[-MAX_ACTIONS_KEPT:]:
        if not isinstance(item, dict):
            continue
        entry: Dict[str, Any] = {}
        step = item.get("step")
        if _is_number(step):
            entry["step"] = int(step)
        entry["action"] = _clean_str(item.get("action"), 40)
        entry["summary"] = _clean_str(item.get("summary"), 380)
        entry["ok"] = item.get("ok") is True
        entry["result"] = _clean_str(item.get("result"), 550)
        result.append(entry)
    return result


def _sanitize_selections(raw: Any) -> Tuple[List[Dict[str, Any]], List[Tuple[str, str]]]:
    """Returns (selections for the prompt, [(label, image_data_url), ...])."""
    result: List[Dict[str, Any]] = []
    images: List[Tuple[str, str]] = []
    if not isinstance(raw, list):
        return result, images
    for item in raw[-4:]:
        if not isinstance(item, dict):
            continue
        selection: Dict[str, Any] = {}
        for key, limit in (("id", 40), ("kind", 24), ("title", 120), ("description", 500),
                           ("selector", 500), ("text", 500)):
            value = item.get(key)
            if isinstance(value, str) and value != "":
                selection[key] = value[:limit]
        bounds = item.get("bounds")
        if isinstance(bounds, dict):
            clean = {}
            for key in ("x", "y", "width", "height"):
                number = _clean_number_pair(bounds.get(key), 0, 20000)
                if number is None:
                    clean = {}
                    break
                clean[key] = number
            if clean:
                selection["bounds"] = clean
        image = item.get("image")
        if _is_image_data_url(image, 2_000_000):
            selection["image"] = "attached"
            images.append((selection.get("id", "selection"), image))  # type: ignore[arg-type]
        result.append(selection)
    return result, images


def validate_step_request(body: Any) -> Dict[str, Any]:
    if not isinstance(body, dict):
        raise RequestError(400, "INVALID_REQUEST", "Request body must be a JSON object.")
    goal_raw = body.get("goal")
    if not isinstance(goal_raw, str) or not goal_raw.strip():
        raise RequestError(400, "INVALID_REQUEST", "goal is required.")
    goal = goal_raw.strip()[:2000]
    observation = sanitize_observation(body.get("observation"))
    selections, selection_images = _sanitize_selections(body.get("selections"))
    allowed_apps: List[str] = []
    scope = body.get("scope")
    if isinstance(scope, dict) and isinstance(scope.get("allowedApps"), list):
        for app in scope["allowedApps"][:50]:
            if isinstance(app, str) and app.strip():
                allowed_apps.append(app.strip()[:100])
    task_id = body.get("taskId")
    if not isinstance(task_id, str) or not task_id.strip():
        task_id = ""
    mode = body.get("mode", "task")
    if mode not in MODES:
        raise RequestError(400, "INVALID_REQUEST", "mode must be ask, task or auto.")

    def whole(key: str, lo: int, hi: int) -> Optional[int]:
        value = body.get(key)
        if value is None:
            return None
        if isinstance(value, bool) or not isinstance(value, int) or not lo <= value <= hi:
            raise RequestError(400, "INVALID_REQUEST", "%s must be a whole number from %d to %d." % (key, lo, hi))
        return value

    auto_amount = body.get("autoAmount", False)
    if not isinstance(auto_amount, bool):
        raise RequestError(400, "INVALID_REQUEST", "autoAmount must be true or false.")
    return {
        "mode": mode,
        "max_steps": whole("maxSteps", 0, MAX_TASK_STEPS),
        "auto_amount": auto_amount,
        "tap_interval_ms": whole("tapIntervalMs", 10, 60000),
        "task_id": task_id.strip()[:100],
        "goal": goal,
        "messages": _sanitize_messages(body.get("messages")),
        "action_log": _sanitize_action_log(body.get("actionLog")),
        "selections": selections,
        "selection_images": selection_images,
        "allowed_apps": allowed_apps,
        "observation": observation,
    }


# ---------------------------------------------------------------------------
# Prompt construction
# ---------------------------------------------------------------------------

SYSTEM_PROMPT = """You are Screen Agent, the decision brain of an Android phone automation app. On each step you get the user's goal, a fresh screenshot and an accessibility-tree observation of the phone screen, plus a log of recent actions. You choose exactly ONE next action. The app performs it on the phone, then calls you again with the result.

OUTPUT FORMAT
Reply with ONE JSON object and nothing else (no markdown, no code fences, no text outside the JSON):
{"thought":"<one short sentence>","action":{...one action...},"risk":{"required":false,"reasons":[]}}
"action" is required. "thought" and "risk" are optional. Do not add extra fields to "action": unknown fields make the app reject the whole action and stop the task.

ACTIONS (use exactly these action names and field names)
- {"action":"tap","target":"Sign in"} - tap the element whose text, description or view id matches. Prefer this form.
- {"action":"tap","x":540,"y":1200} - tap screen pixel coordinates.
- {"action":"tap","target":"Like","count":50,"intervalMs":200} - tap the same target many times in one action. "count" is 1-1000 (default 1). "intervalMs" is the time between tap starts in milliseconds, 10-60000; choose the speed the task needs, or omit it to use the user's default. Use it when the goal needs many taps on the same spot (for example 100 likes, or pressing "+" 20 times). The app does all taps in one step, and the Stop button ends the loop between taps. Do not use count when the screen changes after each tap; then use one tap per step and call see.
- {"action":"doubleTap", ...} - same targeting fields as tap (no count or intervalMs).
- {"action":"longPress", ..., "ms":800} - press and hold (ms 100-10000, default 800).
- {"action":"typeText","text":"hello","submit":false} - replace the text of the currently focused editable field. "submit":true presses Enter after typing. Tap the field first if none is focused. The app refuses to type into password or secret fields.
- {"action":"pressKey","key":"enter"} - supported keys: enter (or return), back (escape/esc), home, recents (appswitch), notifications, quicksettings (Android 12+), powerdialog (Android 12+).
- {"action":"drag","from":{"x":..,"y":..},"to":{"x":..,"y":..},"ms":500} - press at "from" and drag to "to" (ms 100-10000, default 500). Use for sliders and drawing.
- {"action":"scroll","direction":"down","amount":400} - scroll the page in that direction: "down" shows content further down, "up" goes back up, "left" and "right" go sideways (amount 20-5000, default 400).
- {"action":"swipe","direction":"up","distance":300,"ms":300} - move one finger in that direction; "up" moves the finger up, which scrolls the page down (distance 10-5000, ms 100-5000).
- {"action":"pinch","center":{"x":..,"y":..},"scale":2.0} - two-finger pinch around a point; scale 0.2-5.0; scale below 1 zooms IN (fingers spread), scale above 1 zooms OUT (fingers close).
- {"action":"wait","ms":1000} - do nothing for a moment (ms 0-10000). Use while a page or animation loads. Waiting, see, failed and denied actions do not count as steps. Do not wait again and again: pick the smallest wait that fits (usually 500-3000 ms).
- {"action":"see"} - take a new screenshot when you are unsure what changed.
- {"action":"done","summary":"..."} - finish the task (summary 1-8000 characters). Use it only when the goal is reached or cannot be done, and say why in the summary.

TARGETING AND COORDINATES
- The app resolves "target" by matching element text, content description and view id (case-insensitive, partial match). You may force a kind with the prefixes "text:", "desc:" or "id:", or tap a rectangle with "bounds:left,top,right,bottom".
- Element "bounds" in the observation are [left, top, width, height] in screen pixels. The centre of an element is (left + width/2, top + height/2). The x and y in actions are screen pixels in the same space as observation.screen (width, height).
- The attached screenshot may be scaled down; do not read pixel numbers from the picture itself. Use element bounds or "target" for precision.
- Elements with "password": true are redacted. Never try to read, tap into or type into password fields.

HOW TO WORK
- Read the observation and the screenshot, compare them with the goal, and pick the single most useful next action.
- If the previous action failed, read the error in the action log and change approach (different target, coordinates, scroll, wait or see). Do not repeat the same failing action.
- If the control you need is not on screen, scroll or swipe to look for it. Do not guess coordinates for controls you cannot see.
- To switch apps, use pressKey "home" or "recents", or open the app from the app drawer or its notification.
- After an action that changes the screen, the next observation shows the result. Check that the expected change happened before you call done.
- Never enter passwords, PINs, one-time codes, card numbers or other secrets. If the task needs them, stop with done and explain that the user must enter them.
- Risky steps (paying, buying, deleting, account or security changes, submitting forms) are shown to the user by the app for confirmation. If you believe an action needs the user's confirmation, add "risk":{"required":true,"reasons":["short reason"]} to your reply. If the log says the user denied an action, do not repeat it; choose a different way or call done.
- If the goal is already visible as complete on the screen, call done. If it is impossible (missing app, login wall, missing data), call done with an honest explanation instead of looping.
- Stay inside the allowed apps list when one is given.
- Tasks have no fixed step limit unless the prompt states one. The task ends when you call done, when the user stops it, or when the time limit (if given in the prompt) is reached. Be efficient and avoid unnecessary actions.
- Write "thought" in English. Write "done" summaries in the language of the goal.
"""


def _compact_element(element: Dict[str, Any]) -> Dict[str, Any]:
    out: Dict[str, Any] = {}
    for key in ("id", "role", "text", "desc", "viewId", "bounds"):
        value = element.get(key)
        if value in (None, "", []):
            continue
        out[key] = value
    for key in ("clickable", "editable", "scrollable", "password"):
        if element.get(key) is True:
            out[key] = True
    return out


def _compact_json(value: Any) -> str:
    return json.dumps(value, ensure_ascii=False, separators=(",", ":"))


def build_user_text(request: Dict[str, Any], step_no: int, max_steps: int,
                    images: List[str], time_left: Optional[float] = None) -> str:
    observation = request["observation"]
    lines: List[str] = []
    lines.append("TASK GOAL: " + request["goal"])
    if max_steps > 0:
        lines.append("STEP: %d of %d (wait does not count as a step; choose one action; finish with done when complete)" % (step_no, max_steps))
    else:
        lines.append("STEP: %d (no step limit; wait does not count as a step; choose one action; finish with done when complete)" % step_no)
    if time_left is not None:
        lines.append("TIME LEFT: about %d s (the task stops automatically when the time limit is reached)" % int(max(0.0, time_left)))
    lines.append("CURRENT APP (package): " + (observation.get("app") or "unknown"))
    screen = observation["screen"]
    lines.append("SCREEN SIZE (pixels): %d x %d" % (int(screen["width"]), int(screen["height"])))
    if request["allowed_apps"]:
        lines.append("ALLOWED APPS (stay inside these): " + ", ".join(request["allowed_apps"]))
    lines.append("")
    lines.append("OBSERVATION NOTE: " + (observation.get("note") or "(none)"))
    lines.append("VISIBLE TEXT:")
    lines.append(observation.get("visibleText") or "(none)")
    lines.append("")
    lines.append("ELEMENTS (one JSON object per line; bounds=[left,top,width,height] in screen pixels; centre=[left+width/2, top+height/2]):")
    elements = observation.get("elements") or []
    if elements:
        for element in elements:
            lines.append(_compact_json(_compact_element(element)))
    else:
        lines.append("(no accessibility elements were reported)")

    if request["selections"]:
        lines.append("")
        lines.append("USER SELECTIONS (the user attached these on purpose; use them as context):")
        for selection in request["selections"]:
            lines.append(_compact_json(selection))

    if request["action_log"]:
        lines.append("")
        lines.append("RECENT ACTION LOG (oldest first; do not repeat failed actions):")
        for entry in request["action_log"]:
            lines.append(_compact_json(entry))

    lines.append("")
    if images:
        labels = ["current screen screenshot (password fields redacted)"]
        for selection_id, _ in request["selection_images"]:
            labels.append("image of selection %s" % selection_id)
        lines.append("ATTACHED IMAGES IN ORDER: " + "; ".join("%d) %s" % (i + 1, l) for i, l in enumerate(labels)))
    else:
        lines.append('No screenshot is attached to this step. Rely on the accessibility tree and visible text, or use {"action":"see"} if you need a fresh screenshot.')
    lines.append("")
    mode = request.get("mode", "task")
    if mode == "ask":
        lines.append('ASK MODE: answer the question in text. The only allowed action is "done" with the full answer as summary.')
    elif mode == "auto":
        intent = request.get("intent")
        if intent:
            lines.append("AUTO MODE: intent is %s." % intent)
        else:
            lines.append('AUTO MODE: add a top-level "intent" field: "question", "task" or "both". No action runs without it.')
        lines.append('For a question, answer with done. For both, act first and put the answer in the done summary.')
    if request.get("want_estimate"):
        lines.append('Add a top-level "estimatedSteps" field (1-10000): successful actions you expect this task to need.')
    if request.get("tap_interval_ms"):
        lines.append("DEFAULT TAP INTERVAL: %d ms." % request["tap_interval_ms"])
    if request.get("stuck"):
        lines.append("WARNING: recent actions are not making progress. Try a different approach. Repeating is fine only if the goal needs it.")
    lines.append('Reply now with ONLY the JSON object: {"thought":"...","action":{...},"risk":{"required":false,"reasons":[]}}')
    return "\n".join(lines)


def build_model_messages(request: Dict[str, Any], step_no: int, max_steps: int,
                         time_left: Optional[float] = None) -> List[Dict[str, Any]]:
    images: List[str] = []
    screenshot = request["observation"].get("screenshot")
    if isinstance(screenshot, str) and screenshot:
        images.append(screenshot)
    for _, image in request["selection_images"]:
        images.append(image)
    user_text = build_user_text(request, step_no, max_steps, images, time_left)
    messages: List[Dict[str, Any]] = [{"role": "system", "content": SYSTEM_PROMPT}]
    for message in request["messages"]:
        messages.append({"role": message["role"], "content": message["content"]})
    if images:
        parts: List[Dict[str, Any]] = [{"type": "text", "text": user_text}]
        for image in images:
            parts.append({"type": "image_url", "image_url": {"url": image}})
        messages.append({"role": "user", "content": parts})
    else:
        messages.append({"role": "user", "content": user_text})
    return messages


# ---------------------------------------------------------------------------
# OpenRouter client
# ---------------------------------------------------------------------------

def _describe_net_error(exc: BaseException) -> str:
    if isinstance(exc, urllib.error.HTTPError):
        return "HTTP %d" % exc.code
    if isinstance(exc, urllib.error.URLError):
        reason = exc.reason
        if isinstance(reason, (socket.timeout, TimeoutError)):
            return "connection timed out"
        return scrub(reason, 160) or "connection failed"
    if isinstance(exc, (socket.timeout, TimeoutError)):
        return "connection timed out"
    return scrub(exc, 160) or exc.__class__.__name__


def _extract_upstream_message(detail_text: str) -> str:
    try:
        data = json.loads(detail_text)
    except Exception:
        return ""
    if isinstance(data, dict):
        err = data.get("error")
        if isinstance(err, dict):
            msg = err.get("message")
            if isinstance(msg, str):
                return scrub(msg, 240)
        if isinstance(err, str):
            return scrub(err, 240)
        if isinstance(data.get("message"), str):
            return scrub(data["message"], 240)
    return ""


def _map_http_error(status: int, detail_text: str, model: str) -> UpstreamError:
    detail = _extract_upstream_message(detail_text)
    LOG.warning("OpenRouter HTTP %s: %s", status, detail or "(no detail)")
    if status in (401, 403):
        return UpstreamError(502, "PROVIDER_AUTH",
                             "OpenRouter rejected the server's API key. Check OPENROUTER_API_KEY on the server.")
    if status == 402:
        return UpstreamError(502, "PROVIDER_CREDITS",
                             "OpenRouter says the account has insufficient credits. Add credits in OpenRouter.")
    if status == 404:
        return UpstreamError(502, "MODEL_UNAVAILABLE",
                             "The model %s is not available on OpenRouter. Check OPENROUTER_MODEL." % model)
    if status == 429:
        return UpstreamError(429, "PROVIDER_RATE_LIMITED",
                             "OpenRouter rate limit reached. Wait a moment and try again.")
    if status in (408, 504):
        return UpstreamError(504, "PROVIDER_TIMEOUT",
                             "OpenRouter did not answer in time. Try again or choose a faster model.")
    if status == 400 or status == 413:
        suffix = (": " + detail) if detail else ""
        return UpstreamError(502, "PROVIDER_REJECTED",
                             "OpenRouter rejected the request%s" % suffix)
    if status >= 500:
        return UpstreamError(502, "PROVIDER_ERROR",
                             "OpenRouter had a server error (HTTP %d). Try again." % status)
    suffix = (": " + detail) if detail else ""
    return UpstreamError(502, "PROVIDER_ERROR", "OpenRouter request failed (HTTP %d)%s" % (status, suffix))


def call_openrouter(config: Config, payload: Dict[str, Any], timeout: float) -> Dict[str, Any]:
    url = config.base_url.rstrip("/") + "/chat/completions"
    data = json.dumps(payload, ensure_ascii=False).encode("utf-8")
    headers = {
        "Authorization": "Bearer " + config.api_key,
        "Content-Type": "application/json",
        "Accept": "application/json",
        "User-Agent": USER_AGENT,
    }
    if config.referer:
        headers["HTTP-Referer"] = config.referer
    if config.app_title:
        headers["X-Title"] = config.app_title
    request = urllib.request.Request(url, data=data, headers=headers, method="POST")
    try:
        with urllib.request.urlopen(request, timeout=max(1.0, timeout)) as response:
            raw = response.read(MAX_UPSTREAM_RESPONSE_BYTES + 1)
    except urllib.error.HTTPError as exc:
        detail = ""
        try:
            detail = exc.read(65536).decode("utf-8", "replace")
        except Exception:
            pass
        raise _map_http_error(exc.code, detail, config.model)
    except (socket.timeout, TimeoutError):
        raise UpstreamError(504, "PROVIDER_TIMEOUT",
                            "OpenRouter did not answer in time. Try again or choose a faster model.")
    except urllib.error.URLError as exc:
        reason = exc.reason
        if isinstance(reason, (socket.timeout, TimeoutError)):
            raise UpstreamError(504, "PROVIDER_TIMEOUT",
                                "OpenRouter did not answer in time. Try again or choose a faster model.")
        LOG.warning("OpenRouter connection failed: %s", _describe_net_error(exc))
        raise UpstreamError(502, "PROVIDER_UNREACHABLE",
                            "Cannot reach OpenRouter from the server. Check the phone's internet connection.")
    except OSError as exc:
        LOG.warning("OpenRouter connection failed: %s", _describe_net_error(exc))
        raise UpstreamError(502, "PROVIDER_UNREACHABLE",
                            "Cannot reach OpenRouter from the server. Check the phone's internet connection.")
    if len(raw) > MAX_UPSTREAM_RESPONSE_BYTES:
        raise UpstreamError(502, "PROVIDER_ERROR", "OpenRouter sent a response that is too large.")
    try:
        decoded = json.loads(raw.decode("utf-8"))
    except Exception:
        raise UpstreamError(502, "PROVIDER_ERROR", "OpenRouter sent a response that is not valid JSON.")
    if not isinstance(decoded, dict):
        raise UpstreamError(502, "PROVIDER_ERROR", "OpenRouter sent an unexpected response.")
    return decoded


def extract_reply_content(response: Dict[str, Any]) -> str:
    if response.get("error"):
        err = response["error"]
        message = err.get("message") if isinstance(err, dict) else err
        raise UpstreamError(502, "PROVIDER_ERROR", "OpenRouter error: " + (scrub(message, 240) or "unknown error"))
    choices = response.get("choices")
    if not isinstance(choices, list) or not choices or not isinstance(choices[0], dict):
        raise UpstreamError(502, "PROVIDER_EMPTY_RESPONSE", "OpenRouter returned no answer. Try again.")
    choice = choices[0]
    message = choice.get("message") if isinstance(choice.get("message"), dict) else {}
    content = message.get("content")
    if isinstance(content, list):
        text_parts: List[str] = []
        for part in content:
            if isinstance(part, dict) and isinstance(part.get("text"), str):
                text_parts.append(part["text"])
            elif isinstance(part, str):
                text_parts.append(part)
        content = "".join(text_parts)
    if not isinstance(content, str):
        content = ""
    content = content.strip()
    if not content:
        if choice.get("finish_reason") == "length":
            raise UpstreamError(502, "BAD_MODEL_OUTPUT",
                                "The AI model ran out of output tokens before it wrote an action. Try again or raise OPENROUTER_MAX_TOKENS.")
        raise UpstreamError(502, "PROVIDER_EMPTY_RESPONSE", "The AI model returned an empty reply. Try again.")
    return content


def parse_json_object(content: str) -> Tuple[Optional[Dict[str, Any]], Optional[str]]:
    text = content.strip()
    if text.startswith("```"):
        text = re.sub(r"^```[A-Za-z0-9_\-]*\s*", "", text)
        text = re.sub(r"\s*```\s*$", "", text).strip()
    candidates = [text]
    first = text.find("{")
    if first > 0:
        candidates.append(text[first:])
    for candidate in candidates:
        try:
            obj = json.loads(candidate)
        except Exception:
            try:
                obj, _ = json.JSONDecoder().raw_decode(candidate)
            except Exception:
                continue
        if isinstance(obj, dict):
            return obj, None
        return None, "The reply must be a JSON object."
    return None, "The reply was not valid JSON."


_WRAPPER_KEYS = frozenset({"thought", "thoughts", "reasoning", "reason", "explanation", "plan", "comment"})


def parse_model_reply(content: str) -> Tuple[Optional[Dict[str, Any]], Optional[str]]:
    """Turn model text into (validated action, model_risk, risk_level, thought) or an error string."""
    obj, error = parse_json_object(content)
    if obj is None:
        return None, error
    thought: Optional[str] = None
    model_risk: Optional[Dict[str, Any]] = None
    raw_action: Any
    if isinstance(obj.get("action"), dict):
        raw_action = obj["action"]
        if isinstance(obj.get("risk"), dict):
            model_risk = obj["risk"]
        if isinstance(obj.get("thought"), str):
            thought = obj["thought"]
    elif isinstance(obj.get("action"), str):
        # The model flattened the action object; rebuild it from the top-level fields.
        raw_action = {}
        for key, value in obj.items():
            if key in _WRAPPER_KEYS:
                if key == "thought" and isinstance(value, str):
                    thought = value
                continue
            if key == "risk" and isinstance(value, dict):
                model_risk = value
                continue
            raw_action[key] = value
    else:
        return None, 'Missing "action" object. Reply like {"action":{"action":"tap","target":"..."}}.'
    action, risk_level, verr = validate_action(raw_action)
    if action is None:
        return None, verr
    if thought:
        thought = thought.strip()[:300]
    return {"action": action, "model_risk": model_risk, "risk_level": risk_level, "thought": thought,
            "intent": obj.get("intent"), "estimate": obj.get("estimatedSteps")}, None


class ModelCatalog:
    """Caches OpenRouter's /models list to verify the model exists and accepts images."""

    def __init__(self, config: Config):
        self.config = config
        self._lock = threading.Lock()
        self._cache: Optional[Dict[str, Any]] = None

    def check(self) -> Dict[str, Any]:
        now = time.monotonic()
        with self._lock:
            if self._cache is not None and now < self._cache["expires"]:
                return self._cache["value"]
        value = self._fetch()
        ttl = self.config.model_check_ttl if value["checked"] else self.config.model_check_fail_ttl
        with self._lock:
            self._cache = {"expires": time.monotonic() + ttl, "value": value}
        return value

    def _fetch(self) -> Dict[str, Any]:
        url = self.config.base_url.rstrip("/") + "/models"
        request = urllib.request.Request(url, headers={"Accept": "application/json", "User-Agent": USER_AGENT})
        try:
            with urllib.request.urlopen(request, timeout=self.config.model_check_timeout) as response:
                raw = response.read(4_000_000)
            data = json.loads(raw.decode("utf-8"))
        except Exception as exc:
            return {"checked": False, "exists": None, "vision": None, "jsonMode": None, "error": _describe_net_error(exc)}
        items = data.get("data") if isinstance(data, dict) else None
        if not isinstance(items, list):
            return {"checked": False, "exists": None, "vision": None, "jsonMode": None, "error": "unexpected model list"}
        found = None
        for item in items:
            if isinstance(item, dict) and item.get("id") == self.config.model:
                found = item
                break
        if found is None:
            return {"checked": True, "exists": False, "vision": None, "jsonMode": None, "error": None}
        architecture = found.get("architecture") if isinstance(found.get("architecture"), dict) else {}
        modalities = architecture.get("input_modalities")
        vision = ("image" in modalities) if isinstance(modalities, list) else None
        supported = found.get("supported_parameters")
        json_mode = ("response_format" in supported) if isinstance(supported, list) else None
        return {"checked": True, "exists": True, "vision": vision, "jsonMode": json_mode, "error": None}


# ---------------------------------------------------------------------------
# Task state
# ---------------------------------------------------------------------------

def _format_seconds(seconds: float) -> str:
    if seconds >= 60 and abs(seconds - round(seconds)) < 1e-6 and int(round(seconds)) % 60 == 0:
        return "%d min" % (int(round(seconds)) // 60)
    if abs(seconds - round(seconds)) < 1e-6:
        return "%d s" % int(round(seconds))
    return "%g s" % seconds


def check_mode(mode: str, intent: Optional[str], parsed: Dict[str, Any]) -> str:
    """Server-side action blocking. Returns an error for the model, or ""."""
    name = parsed["action"].get("action")
    if mode == "ask" and name != "done":
        return "Ask mode allows no phone actions. Answer with the done action."
    if mode == "auto":
        intent = intent or parsed.get("intent")
        if intent not in INTENTS:
            return 'Auto mode needs a top-level "intent": "question", "task" or "both".'
        if intent == "question" and name != "done":
            return "A question allows no phone actions. Answer with the done action."
    return ""


def _fingerprint(observation: Dict[str, Any]) -> int:
    return hash((observation.get("app"), observation.get("visibleText"),
                 _compact_json([_compact_element(e) for e in observation.get("elements") or []])))


class Task:
    def __init__(self, task_id: str, max_steps: int, time_limit: float = 0.0):
        self.id = task_id
        self.max_steps = max_steps
        self.time_limit = time_limit
        self.steps = 0
        self.intent: Optional[str] = None
        self.estimated = False
        self.pending: Optional[Tuple[str, int]] = None   # (action JSON, screen) awaiting its result
        self.history: List[Tuple[str, int]] = []
        self.no_progress = 0
        self.cancelled = False
        self.closed = False
        self.created = time.monotonic()
        self.updated = self.created
        self.step_lock = threading.Lock()      # serialises step calls for this task
        self.state_lock = threading.Lock()     # guards quick state changes (cancel, counters)


# ---------------------------------------------------------------------------
# Application logic
# ---------------------------------------------------------------------------

class App:
    def __init__(self, config: Config):
        self.config = config
        self.catalog = ModelCatalog(config)
        self.selffix = selffix.SelfFix(config, sys.modules[__name__])
        self._tasks: Dict[str, Task] = {}
        self._tasks_lock = threading.Lock()

    # -- tasks -------------------------------------------------------------

    def _purge_tasks(self) -> None:
        now = time.monotonic()
        expired = [tid for tid, task in self._tasks.items()
                   if now - task.updated > self.config.task_ttl and not task.step_lock.locked()]
        for tid in expired:
            self._tasks.pop(tid, None)

    def _get_or_create_task(self, task_id: str) -> Task:
        with self._tasks_lock:
            task = self._tasks.get(task_id) if task_id else None
            if task is None:
                self._purge_tasks()
                task = Task("task_" + secrets.token_hex(8), self.config.max_steps, self.config.time_limit)
                self._tasks[task.id] = task
            return task

    def _record_result(self, task: Task, request: Dict[str, Any]) -> bool:
        """Count the previous action only if it succeeded and made progress. Returns stuck."""
        pending, task.pending = task.pending, None
        log = request["action_log"]
        if pending is None:
            return False
        name = json.loads(pending[0])["action"]
        screen = _fingerprint(request["observation"])
        repeated = bool(task.history) and task.history[-1] == pending and screen == pending[1]
        if name not in ("wait", "see") and log and log[-1]["ok"] and not repeated:
            task.steps += 1
            task.no_progress = 0
        else:
            task.no_progress += 1
        task.history = (task.history + [pending])[-6:]
        same = len(task.history) == 6 and len(set(task.history)) == 1
        return same or task.no_progress >= 12

    def app_error(self, body: Any) -> Tuple[int, Dict[str, Any]]:
        if not isinstance(body, dict) or body.get("type") != "app_error" or not isinstance(body.get("message"), str):
            raise RequestError(400, "INVALID_REQUEST", "Expected type app_error and a message.")
        message = selffix.redact(body["message"][:1000], scrub, 1000)
        LOG.error("app error: %s", message)
        self.selffix.submit("app_error", message)
        return 200, {"ok": True}

    # -- endpoints ---------------------------------------------------------

    def health(self) -> Tuple[int, Dict[str, Any]]:
        if not self.config.api_key:
            return 200, {
                "ok": True, "status": "ok", "provider": "openrouter", "providerReady": False,
                "model": self.config.model, "vision": None, "keyConfigured": False,
                "detail": "OPENROUTER_API_KEY is not set on the server.",
            }
        catalog = self.catalog.check()
        if not catalog["checked"]:
            ready = False
            detail = "Could not verify the model with OpenRouter: %s" % (catalog.get("error") or "unknown error")
        elif not catalog["exists"]:
            ready = False
            detail = "Model %s is not listed by OpenRouter. Check OPENROUTER_MODEL." % self.config.model
        elif catalog["vision"] is False:
            ready = False
            detail = "Model %s does not accept image input. Choose a vision model." % self.config.model
        else:
            ready = True
            detail = "OK"
        return 200, {
            "ok": True, "status": "ok", "provider": "openrouter", "providerReady": ready,
            "model": self.config.model, "vision": catalog["vision"], "keyConfigured": True,
            "detail": detail,
        }

    def cancel(self, body: Any) -> Tuple[int, Dict[str, Any]]:
        if not isinstance(body, dict):
            raise RequestError(400, "INVALID_REQUEST", "Request body must be a JSON object.")
        task_id = body.get("taskId")
        if not isinstance(task_id, str) or not task_id.strip():
            raise RequestError(400, "INVALID_REQUEST", "taskId is required.")
        task_id = task_id.strip()[:100]
        with self._tasks_lock:
            task = self._tasks.get(task_id)
        if task is not None:
            with task.state_lock:
                task.cancelled = True
                task.updated = time.monotonic()
        LOG.info("cancel task=%s found=%s", task_id, task is not None)
        return 200, {"ok": True, "taskId": task_id, "cancelled": task is not None}

    def step(self, body: Any) -> Tuple[int, Dict[str, Any]]:
        request = validate_step_request(body)
        task = self._get_or_create_task(request["task_id"])
        if not task.step_lock.acquire(blocking=False):
            raise RequestError(409, "TASK_BUSY", "A step for this task is already running.")
        try:
            with task.state_lock:
                if task.cancelled:
                    raise RequestError(409, "TASK_CANCELLED", "This task was cancelled.")
                if task.closed:
                    raise RequestError(409, "TASK_FINISHED", "This task is already finished.")
                now = time.monotonic()
                stuck = self._record_result(task, request)
                if request["max_steps"] is not None and not (request["auto_amount"] and task.estimated):
                    task.max_steps = request["max_steps"]
                request["intent"] = task.intent
                request["want_estimate"] = request["auto_amount"] and not task.estimated
                request["stuck"] = stuck
                if stuck:
                    LOG.warning("task=%s looks stuck", task.id)
                    self.selffix.submit("stuck", "Recent actions: %s" % [h[0][:200] for h in task.history])
                if task.time_limit > 0 and now - task.created >= task.time_limit:
                    task.closed = True
                    summary = "Stopped: the time limit (%s) was reached." % _format_seconds(task.time_limit)
                    return 200, {
                        "ok": True, "taskId": task.id, "step": task.steps, "maxSteps": task.max_steps,
                        "action": {"action": "done", "summary": summary},
                        "risk": {"required": False, "reasons": []},
                    }
                if task.max_steps > 0 and task.steps >= task.max_steps:
                    task.closed = True
                    summary = "Stopped: the step limit (%d) was reached." % task.max_steps
                    return 200, {
                        "ok": True, "taskId": task.id, "step": task.steps, "maxSteps": task.max_steps,
                        "action": {"action": "done", "summary": summary},
                        "risk": {"required": False, "reasons": []},
                    }
                step_no = task.steps + 1
                time_left = None
                if task.time_limit > 0:
                    time_left = max(0.0, task.time_limit - (now - task.created))
                task.updated = now
            result = self._run_model_step(request, task, step_no, time_left)
            with task.state_lock:
                if task.cancelled:
                    raise RequestError(409, "TASK_CANCELLED", "This task was cancelled.")
                action = result["action"]
                task.intent = task.intent or result.get("intent")
                if request["want_estimate"]:
                    estimate = result.get("estimate")
                    if isinstance(estimate, int) and not isinstance(estimate, bool) and estimate > 0:
                        # Headroom so a slightly low estimate does not cut the task short.
                        padded = min(MAX_TASK_STEPS, estimate + estimate // 2 + 3)
                        task.max_steps = min(padded, task.max_steps) if task.max_steps > 0 else padded
                        task.estimated = True
                        LOG.info("task=%s estimated steps=%d limit=%d", task.id, estimate, task.max_steps)
                name = action.get("action")
                if name == "done":
                    task.closed = True
                else:
                    task.pending = (_compact_json(action), _fingerprint(request["observation"]))
                task.updated = time.monotonic()
                shown = task.steps + (0 if name in ("done", "wait", "see") else 1)
            payload = {
                "ok": True, "taskId": task.id, "step": shown, "maxSteps": task.max_steps,
                "action": action, "risk": result["risk"],
            }
            if task.intent:
                payload["intent"] = task.intent
            notice = self.selffix.notice()
            if notice:
                payload["notice"] = notice
            return 200, payload
        finally:
            task.step_lock.release()

    def _run_model_step(self, request: Dict[str, Any], task: Task, step_no: int,
                        time_left: Optional[float] = None) -> Dict[str, Any]:
        config = self.config
        if not config.api_key:
            raise RequestError(503, "PROVIDER_NOT_CONFIGURED",
                               "OpenRouter API key is not configured on the server. Set OPENROUTER_API_KEY in ~/screenagent/.env and restart the server.")
        started = time.monotonic()
        deadline = started + STEP_DEADLINE_SECONDS
        messages = build_model_messages(request, step_no, task.max_steps, time_left)
        catalog = self.catalog.check()
        json_mode = catalog.get("jsonMode") is True
        last_error = ""
        attempt = 0
        response: Optional[Dict[str, Any]] = None
        parsed: Optional[Dict[str, Any]] = None

        while attempt < MAX_ATTEMPTS:
            remaining = deadline - time.monotonic()
            if remaining <= 3.0:
                raise UpstreamError(504, "PROVIDER_TIMEOUT",
                                    "OpenRouter did not answer in time. Try again or choose a faster model.")
            attempt += 1
            timeout = min(config.request_timeout, max(5.0, remaining))
            payload: Dict[str, Any] = {
                "model": config.model,
                "messages": messages,
                "stream": False,
                "max_tokens": config.max_tokens,
            }
            if json_mode:
                payload["response_format"] = {"type": "json_object"}
            if config.temperature is not None:
                payload["temperature"] = config.temperature
            if config.reasoning_effort:
                payload["reasoning"] = {"effort": config.reasoning_effort}
            LOG.info("model call task=%s step=%d attempt=%d model=%s messages=%d",
                     task.id, step_no, attempt, config.model, len(messages))
            response = call_openrouter(config, payload, timeout)
            content = extract_reply_content(response)
            parsed, last_error = parse_model_reply(content)
            if parsed is not None:
                last_error = check_mode(request["mode"], task.intent, parsed)
                if last_error:
                    parsed = None
                elif (parsed["action"]["action"] == "tap" and "count" in parsed["action"]
                        and "intervalMs" not in parsed["action"] and request["tap_interval_ms"]):
                    parsed["action"]["intervalMs"] = request["tap_interval_ms"]
            if parsed is not None:
                break
            LOG.warning("model reply rejected task=%s step=%d attempt=%d: %s",
                        task.id, step_no, attempt, scrub(last_error, 200))
            if attempt < MAX_ATTEMPTS:
                remaining = deadline - time.monotonic()
                if remaining < 8.0:
                    break
                messages = list(messages)
                messages.append({"role": "assistant", "content": content[:4000]})
                messages.append({
                    "role": "user",
                    "content": ("Your previous reply was rejected: %s\n"
                                "Reply again with ONLY one valid JSON object: "
                                '{"thought":"...","action":{...},"risk":{"required":false,"reasons":[]}} '
                                "Use exactly the documented action names and field names. "
                                "Do not add extra fields to \"action\" and do not wrap the JSON in markdown." % last_error),
                })

        if parsed is None:
            raise UpstreamError(502, "BAD_MODEL_OUTPUT",
                                "The AI model did not return a valid action (%s). The task was stopped." % (last_error or "unknown error"))

        action = parsed["action"]
        risk = assess_risk(action, parsed.get("risk_level"), parsed.get("model_risk"))
        usage = response.get("usage") if isinstance(response, dict) else None
        tokens = ""
        if isinstance(usage, dict):
            tokens = "prompt=%s completion=%s" % (usage.get("prompt_tokens", "?"), usage.get("completion_tokens", "?"))
            if usage.get("cost") is not None:
                tokens += " cost=%s" % usage.get("cost")
        LOG.info("step done task=%s step=%d action=%s risk=%s attempts=%d latency=%.1fs %s",
                 task.id, step_no, action.get("action"), risk["required"], attempt,
                 time.monotonic() - started, tokens)
        intent = parsed.get("intent") if request["mode"] == "auto" else None
        return {"action": action, "risk": risk, "intent": intent, "estimate": parsed.get("estimate")}


# ---------------------------------------------------------------------------
# HTTP layer
# ---------------------------------------------------------------------------

class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    server_version = "ScreenAgent/" + VERSION
    sys_version = ""
    timeout = 30

    def log_message(self, fmt: str, *args: Any) -> None:
        LOG.info("%s %s", self.address_string(), fmt % args)

    # -- helpers -----------------------------------------------------------

    def _send(self, status: int, payload: Dict[str, Any]) -> None:
        body = json.dumps(payload, ensure_ascii=False).encode("utf-8")
        try:
            self.send_response(status)
            self.send_header("Content-Type", "application/json; charset=utf-8")
            self.send_header("Content-Length", str(len(body)))
            self.send_header("Cache-Control", "no-store")
            self.send_header("Connection", "close")
            self.end_headers()
            self.wfile.write(body)
            self.wfile.flush()
        except (BrokenPipeError, ConnectionResetError, OSError):
            pass
        finally:
            self.close_connection = True

    def _error(self, exc: Exception) -> None:
        if isinstance(exc, (RequestError, UpstreamError)):
            self._send(exc.status, {"ok": False, "error": exc.message, "code": exc.code})
            return
        LOG.exception("Unhandled server error")
        app = getattr(self.server, "app", None)
        if app is not None:
            app.selffix.submit("server_exception", "".join(
                selffix.traceback.format_exception(type(exc), exc, exc.__traceback__)))
        self._send(500, {"ok": False, "error": "Internal server error on the Screen Agent backend. Check the server log.", "code": "INTERNAL"})

    def _check_auth(self) -> None:
        token = self.server.app.config.api_token  # type: ignore[attr-defined]
        if not token:
            return
        header = self.headers.get("Authorization", "")
        scheme, _, value = header.partition(" ")
        if scheme.lower() != "bearer" or not hmac.compare_digest(value.strip().encode("utf-8"), token.encode("utf-8")):
            raise RequestError(401, "UNAUTHORIZED",
                               "Unauthorized. Set the same API token in Screen Agent and on the server.")

    def _read_json(self) -> Any:
        content_type = self.headers.get("Content-Type", "")
        if content_type and not content_type.lower().startswith("application/json"):
            raise RequestError(415, "UNSUPPORTED_CONTENT_TYPE", "Content-Type must be application/json.")
        raw_length = self.headers.get("Content-Length")
        if raw_length is None:
            raise RequestError(411, "LENGTH_REQUIRED", "Content-Length is required.")
        try:
            length = int(raw_length)
        except ValueError:
            raise RequestError(400, "INVALID_REQUEST", "Content-Length is not valid.")
        if length < 0:
            raise RequestError(400, "INVALID_REQUEST", "Content-Length is not valid.")
        if length > self.server.app.config.max_body_bytes:  # type: ignore[attr-defined]
            raise RequestError(413, "PAYLOAD_TOO_LARGE", "Request body is too large.")
        data = b""
        while len(data) < length:
            chunk = self.rfile.read(length - len(data))
            if not chunk:
                break
            data += chunk
        if len(data) != length:
            raise RequestError(400, "INVALID_REQUEST", "Request body is incomplete.")
        try:
            text = data.decode("utf-8")
        except UnicodeDecodeError:
            raise RequestError(400, "INVALID_REQUEST", "Request body must be UTF-8 JSON.")
        try:
            return json.loads(text)
        except (ValueError, json.JSONDecodeError):
            raise RequestError(400, "INVALID_REQUEST", "Request body must be valid JSON.")

    # -- routes ------------------------------------------------------------

    def do_GET(self) -> None:
        path = urllib.parse.urlsplit(self.path).path
        if path == "/health":
            try:
                self._check_auth()
                status, payload = self.server.app.health()  # type: ignore[attr-defined]
                self._send(status, payload)
            except Exception as exc:
                self._error(exc)
        elif path in ("/api/agent/step", "/api/agent/cancel"):
            self._send(405, {"ok": False, "error": "Method not allowed. Use POST.", "code": "METHOD_NOT_ALLOWED"})
        else:
            self._send(404, {"ok": False, "error": "Not found.", "code": "NOT_FOUND"})

    def do_POST(self) -> None:
        path = urllib.parse.urlsplit(self.path).path
        app: App = self.server.app  # type: ignore[attr-defined]
        try:
            if path == "/health":
                self._send(405, {"ok": False, "error": "Method not allowed. Use GET.", "code": "METHOD_NOT_ALLOWED"})
                return
            if path not in ("/api/agent/step", "/api/agent/cancel", "/api/agent/error"):
                self._send(404, {"ok": False, "error": "Not found.", "code": "NOT_FOUND"})
                return
            self._check_auth()
            body = self._read_json()
            if path == "/api/agent/step":
                status, payload = app.step(body)
            elif path == "/api/agent/error":
                status, payload = app.app_error(body)
            else:
                status, payload = app.cancel(body)
            self._send(status, payload)
        except Exception as exc:
            self._error(exc)


class ScreenAgentHTTPServer(ThreadingHTTPServer):
    daemon_threads = True
    allow_reuse_address = True

    def __init__(self, config: Config):
        self.app = App(config)
        super().__init__((config.host, config.port), Handler)


# ---------------------------------------------------------------------------
# Entry point
# ---------------------------------------------------------------------------

def setup_logging(level: str) -> None:
    handler = logging.StreamHandler(sys.stdout)
    handler.setFormatter(logging.Formatter("%(asctime)s %(levelname)s %(message)s", "%H:%M:%S"))
    LOG.handlers[:] = [handler]
    LOG.propagate = False
    LOG.setLevel(getattr(logging, level, logging.INFO))


def _warn_env_permissions(config: Config) -> None:
    if not config.env_file or not os.path.isfile(config.env_file):
        return
    try:
        mode = stat.S_IMODE(os.stat(config.env_file).st_mode)
        if mode & 0o077:
            LOG.warning("%s is readable by other users. Protect it with: chmod 600 %s", config.env_file, config.env_file)
    except OSError:
        pass


def run_check(config: Config) -> int:
    print("Screen Agent backend %s - configuration check" % VERSION)
    print("  OpenRouter key : %s" % ("configured" if config.api_key else "MISSING (set OPENROUTER_API_KEY in %s)" % config.env_file))
    print("  Model          : %s" % config.model)
    print("  OpenRouter API : %s" % config.base_url)
    print("  Listen on      : http://%s:%d" % (config.host, config.port))
    print("  API token      : %s" % ("enabled (shared token required)" if config.api_token else "disabled (local only)"))
    print("  Max steps      : %s" % (str(config.max_steps) if config.max_steps > 0 else "unlimited"))
    print("  Time limit     : %s" % (_format_seconds(config.time_limit) if config.time_limit > 0 else "none"))
    print("  OpenRouter timeout: %.0f s" % config.request_timeout)
    if not config.api_key:
        print("RESULT: no API key, cannot test OpenRouter.")
        return 2
    catalog = ModelCatalog(config).check()
    if not catalog["checked"]:
        print("RESULT: could not reach OpenRouter model list: %s" % catalog.get("error"))
        return 1
    if not catalog["exists"]:
        print("RESULT: model %s is not listed by OpenRouter." % config.model)
        return 1
    print("  Model exists   : yes")
    print("  Accepts images : %s" % ("yes" if catalog["vision"] else "NO"))
    print("  JSON mode      : %s" % ("supported" if catalog["jsonMode"] else "not advertised"))
    if not catalog["vision"]:
        print("RESULT: choose a vision-capable model (OPENROUTER_MODEL).")
        return 1
    print("RESULT: OK - OpenRouter is reachable and the model accepts images.")
    return 0


def main(argv: Optional[List[str]] = None) -> int:
    argv = list(sys.argv[1:] if argv is None else argv)
    try:
        config = Config.from_env(os.environ)
    except ConfigError as exc:
        print("Configuration error: %s" % exc, file=sys.stderr)
        return 2
    setup_logging(config.log_level)
    if "--check" in argv:
        return run_check(config)

    _warn_env_permissions(config)
    if not config.api_key:
        LOG.warning("OPENROUTER_API_KEY is not set. The server will start, but /health reports providerReady=false and agent steps will fail until you add it to %s.", config.env_file)
    if config.api_token and len(config.api_token) < 12:
        LOG.warning("SCREENAGENT_API_TOKEN is short. Use a long random token.")
    try:
        httpd = ScreenAgentHTTPServer(config)
    except OSError as exc:
        if exc.errno == errno.EADDRINUSE:
            print("Port %d is already in use. Stop the old server first (pkill -f 'python3 server.py') or set SCREENAGENT_PORT." % config.port, file=sys.stderr)
        else:
            print("Could not start the server: %s" % exc, file=sys.stderr)
        return 1

    LOG.info("Screen Agent backend %s listening on http://%s:%d", VERSION, config.host, config.port)
    LOG.info("Model: %s  key: %s  api-token: %s  max-steps: %s  time-limit: %s",
             config.model, "configured" if config.api_key else "MISSING",
             "enabled" if config.api_token else "disabled",
             str(config.max_steps) if config.max_steps > 0 else "unlimited",
             _format_seconds(config.time_limit) if config.time_limit > 0 else "none")
    try:
        httpd.serve_forever(poll_interval=0.25)
    except KeyboardInterrupt:
        LOG.info("Stopping server...")
    finally:
        httpd.server_close()
    return 0


if __name__ == "__main__":
    sys.exit(main())
