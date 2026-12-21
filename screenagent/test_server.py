#!/usr/bin/env python3
"""Self-tests for the Screen Agent backend (standard library only).

Run on the phone or on a PC:
    python3 test_server.py

The default run uses a local fake OpenRouter server, so it needs no API key
and spends no credits. It exercises the real HTTP server, the real request /
response schemas of the ScreenAgent APK and the action validator.

To also make one real OpenRouter call:
    RUN_LIVE_TEST=1 OPENROUTER_API_KEY=sk-or-... python3 test_server.py
"""

import base64
import json
import logging
import os
import sys
import threading
import time
import unittest
import urllib.error
import urllib.request
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)

import server as sa  # noqa: E402

TEST_KEY = "sk-or-v1-test-secret-key-0000000000000000000000000000"
TINY_IMAGE = "data:image/jpeg;base64," + base64.b64encode(b"\xff\xd8\xff\xe0" + b"\x00" * 48).decode()
SAMPLE_IMAGE_PATH = os.path.join(HERE, "sample_screen.jpg")

logging.getLogger("screenagent").addHandler(logging.NullHandler())
logging.getLogger("screenagent").propagate = False


def sample_screenshot():
    """A real 540x1200 JPEG (Settings screen drawing) if the fixture is present."""
    try:
        with open(SAMPLE_IMAGE_PATH, "rb") as fh:
            raw = fh.read()
        if raw[:2] == b"\xff\xd8":
            return "data:image/jpeg;base64," + base64.b64encode(raw).decode("ascii")
    except OSError:
        pass
    return TINY_IMAGE


def action_reply(action, thought="test", risk=None):
    obj = {"thought": thought, "action": action}
    if risk is not None:
        obj["risk"] = risk
    return json.dumps(obj)


def apk_step_body(task_id=None, action_log=None, messages=None, goal="Open Wi-Fi settings",
                  screenshot=True, elements=None, selections=None, allowed_apps=None):
    """A request shaped exactly like the one the ScreenAgent APK sends."""
    if elements is None:
        elements = [
            {"id": "el-1", "role": "text", "text": "Settings", "desc": "",
             "viewId": "com.android.settings:id/title", "bounds": [0, 80, 1080, 150],
             "clickable": False, "editable": False, "scrollable": False},
            {"id": "el-2", "role": "button", "text": "Wi-Fi", "desc": "Wi-Fi settings",
             "viewId": "com.android.settings:id/wifi", "bounds": [100, 400, 800, 120],
             "clickable": True, "editable": False, "scrollable": False},
            {"id": "el-3", "role": "input", "text": "", "desc": "Search settings",
             "viewId": "com.android.settings:id/search", "bounds": [40, 180, 1000, 90],
             "clickable": True, "editable": True, "scrollable": False},
        ]
    observation = {
        "app": "com.android.settings",
        "screen": {"width": 1080, "height": 2400},
        "visibleText": "Settings\nNetwork & internet\nWi-Fi\nBluetooth\nBattery",
        "note": "Initial screen before the task.",
        "elements": elements,
    }
    if screenshot:
        observation["screenshot"] = TINY_IMAGE
    body = {
        "platform": "android",
        "goal": goal,
        "messages": messages or [],
        "selections": selections or [],
        "observation": observation,
        "actionLog": action_log or [],
        "scope": {"allowedApps": allowed_apps or []},
    }
    if task_id:
        body["taskId"] = task_id
    return body


def http(method, url, body=None, headers=None, timeout=20):
    data = None
    hdrs = {"Accept": "application/json"}
    if body is not None:
        if isinstance(body, bytes):
            data = body
        elif isinstance(body, str):
            data = body.encode("utf-8")
        else:
            data = json.dumps(body).encode("utf-8")
        hdrs["Content-Type"] = "application/json; charset=utf-8"
    if headers:
        hdrs.update(headers)
    request = urllib.request.Request(url, data=data, headers=hdrs, method=method)
    try:
        with urllib.request.urlopen(request, timeout=timeout) as response:
            return response.status, json.loads(response.read().decode("utf-8")), dict(response.headers)
    except urllib.error.HTTPError as exc:
        raw = exc.read().decode("utf-8", "replace")
        try:
            parsed = json.loads(raw)
        except ValueError:
            parsed = raw
        return exc.code, parsed, dict(exc.headers)


class FakeOpenRouter:
    """Tiny fake of api.openrouter.ai used to test the backend end to end."""

    def __init__(self):
        self.models = [
            {"id": "openai/gpt-6.2-sol",
             "architecture": {"input_modalities": ["text", "image"]},
             "supported_parameters": ["response_format", "temperature"]},
            {"id": "vendor/text-only", "architecture": {"input_modalities": ["text"]},
             "supported_parameters": ["temperature"]},
        ]
        self.models_status = 200
        self.models_requests = 0
        self.chat_requests = []
        self.queue = []
        self.lock = threading.Lock()
        outer = self

        class Handler(BaseHTTPRequestHandler):
            protocol_version = "HTTP/1.1"

            def log_message(self, *args):
                pass

            def _send(self, status, obj=None, raw=None):
                body = raw if raw is not None else json.dumps(obj).encode("utf-8")
                try:
                    self.send_response(status)
                    self.send_header("Content-Type", "application/json")
                    self.send_header("Content-Length", str(len(body)))
                    self.send_header("Connection", "close")
                    self.end_headers()
                    self.wfile.write(body)
                except OSError:
                    pass
                finally:
                    self.close_connection = True

            def do_GET(self):
                if self.path == "/api/v1/models":
                    outer.models_requests += 1
                    if outer.models_status != 200:
                        self._send(outer.models_status, {"error": "models failed"})
                        return
                    self._send(200, {"data": outer.models})
                else:
                    self._send(404, {"error": {"message": "not found"}})

            def do_POST(self):
                length = int(self.headers.get("Content-Length") or 0)
                raw = self.rfile.read(length) if length else b""
                try:
                    body = json.loads(raw.decode("utf-8"))
                except Exception:
                    body = None
                with outer.lock:
                    outer.chat_requests.append({
                        "path": self.path,
                        "headers": {k.lower(): v for k, v in self.headers.items()},
                        "body": body,
                    })
                    behavior = outer.queue.pop(0) if outer.queue else {}
                delay = behavior.get("delay", 0)
                if delay:
                    time.sleep(delay)
                if "raw" in behavior:
                    self._send(behavior.get("status", 200), raw=behavior["raw"])
                    return
                status = behavior.get("status", 200)
                if status == 200 and "error_json" not in behavior:
                    content = behavior.get("content")
                    if content is None:
                        content = action_reply({"action": "wait", "ms": 100})
                    self._send(200, {
                        "id": "gen-test",
                        "model": body.get("model") if isinstance(body, dict) else None,
                        "choices": [{
                            "index": 0,
                            "finish_reason": behavior.get("finish_reason", "stop"),
                            "message": {"role": "assistant", "content": content},
                        }],
                        "usage": {"prompt_tokens": 123, "completion_tokens": 45,
                                  "total_tokens": 168, "cost": 0.0004},
                    })
                else:
                    payload = behavior.get("error_json") or {"error": {"message": "upstream error", "code": status}}
                    self._send(status, payload)

        self.httpd = ThreadingHTTPServer(("127.0.0.1", 0), Handler)
        self.httpd.daemon_threads = True
        self.port = self.httpd.server_address[1]
        self.thread = threading.Thread(target=self.httpd.serve_forever,
                                       kwargs={"poll_interval": 0.05}, daemon=True)
        self.thread.start()

    def stop(self):
        self.httpd.shutdown()
        self.httpd.server_close()


def start_stack(**overrides):
    fake = FakeOpenRouter()
    cfg = sa.Config(
        api_key=TEST_KEY,
        model="openai/gpt-6.2-sol",
        base_url="http://127.0.0.1:%d/api/v1" % fake.port,
        request_timeout=5.0,
        max_tokens=1024,
        temperature=None,
        reasoning_effort="",
        referer="",
        app_title="",
        host="127.0.0.1",
        port=0,
        api_token="",
        max_steps=15,
        time_limit=0.0,
        max_body_bytes=4_000_000,
        model_check_ttl=3600.0,
        model_check_fail_ttl=0.05,
        model_check_timeout=2.0,
        task_ttl=1800.0,
        log_level="CRITICAL",
        env_file="",
    )
    for key, value in overrides.items():
        setattr(cfg, key, value)
    srv = sa.ScreenAgentHTTPServer(cfg)
    thread = threading.Thread(target=srv.serve_forever, kwargs={"poll_interval": 0.05}, daemon=True)
    thread.start()
    base = "http://127.0.0.1:%d" % srv.server_address[1]
    return fake, srv, base


class BackendTestCase(unittest.TestCase):
    def start(self, **overrides):
        fake, srv, base = start_stack(**overrides)
        self.addCleanup(srv.server_close)
        self.addCleanup(srv.shutdown)
        self.addCleanup(fake.stop)
        return fake, base

    def step(self, base, body, headers=None, timeout=20):
        return http("POST", base + "/api/agent/step", body, headers=headers, timeout=timeout)

    def assertErrorResponse(self, status, body, expected_status, expected_code):
        self.assertEqual(status, expected_status, body)
        self.assertIsInstance(body, dict)
        self.assertIs(body.get("ok"), False)
        self.assertEqual(body.get("code"), expected_code)
        self.assertIsInstance(body.get("error"), str)
        self.assertTrue(body["error"])


# ---------------------------------------------------------------------------
# Action validator (port of the APK's Actions.validateInternal)
# ---------------------------------------------------------------------------

class ActionValidatorTests(unittest.TestCase):
    def ok(self, raw, expected):
        action, risk, err = sa.validate_action(raw)
        self.assertIsNone(err, "%r -> %s" % (raw, err))
        self.assertEqual(action, expected)
        return action, risk

    def bad(self, raw, fragment):
        action, _, err = sa.validate_action(raw)
        self.assertIsNone(action, "%r should be rejected" % (raw,))
        self.assertIn(fragment, err)

    def test_basic_actions(self):
        self.ok({"action": "see"}, {"action": "see"})
        self.ok({"action": "tap", "target": "  Wi-Fi  "}, {"action": "tap", "target": "Wi-Fi"})
        self.ok({"action": "tap", "x": 10, "y": 20}, {"action": "tap", "x": 10, "y": 20})
        self.ok({"action": "tap", "target": "Like", "count": 50, "intervalMs": 200},
                {"action": "tap", "target": "Like", "count": 50, "intervalMs": 200})
        self.ok({"action": "tap", "x": 10, "y": 20, "count": 1}, {"action": "tap", "x": 10, "y": 20, "count": 1})
        self.ok({"action": "tap", "target": "Plus", "count": 1000, "intervalMs": 10000},
                {"action": "tap", "target": "Plus", "count": 1000, "intervalMs": 10000})
        self.ok({"action": "tap", "target": "Next", "intervalMs": 50},
                {"action": "tap", "target": "Next", "intervalMs": 50})
        self.ok({"action": "doubleTap", "x": 1.5, "y": 2.5}, {"action": "doubleTap", "x": 1.5, "y": 2.5})
        self.ok({"action": "longPress", "target": "Icon"}, {"action": "longPress", "target": "Icon", "ms": 800})
        self.ok({"action": "longPress", "x": 5, "y": 6, "ms": 1500}, {"action": "longPress", "x": 5, "y": 6, "ms": 1500})
        self.ok({"action": "typeText", "text": "hello"}, {"action": "typeText", "text": "hello", "submit": False})
        self.ok({"action": "typeText", "text": "hi", "submit": True}, {"action": "typeText", "text": "hi", "submit": True})
        self.ok({"action": "pressKey", "key": " back "}, {"action": "pressKey", "key": "back"})
        self.ok({"action": "drag", "from": {"x": 1, "y": 2}, "to": {"x": 3, "y": 4}},
                {"action": "drag", "from": {"x": 1, "y": 2}, "to": {"x": 3, "y": 4}, "ms": 500})
        self.ok({"action": "swipe", "direction": "up", "distance": 400},
                {"action": "swipe", "direction": "up", "distance": 400, "ms": 300})
        self.ok({"action": "pinch", "center": {"x": 100, "y": 200}, "scale": 0.5},
                {"action": "pinch", "center": {"x": 100, "y": 200}, "scale": 0.5})
        self.ok({"action": "scroll", "direction": "down", "amount": 450},
                {"action": "scroll", "direction": "down", "amount": 450})
        self.ok({"action": "wait", "ms": 750}, {"action": "wait", "ms": 750})
        self.ok({"action": "done", "summary": " Wi-Fi is on. "}, {"action": "done", "summary": "Wi-Fi is on."})

    def test_risk_marker_is_returned_separately(self):
        action, risk = self.ok({"action": "tap", "target": "Pay now", "risk": "high"},
                               {"action": "tap", "target": "Pay now"})
        self.assertEqual(risk, "high")
        self.assertNotIn("risk", action)
        action, risk = self.ok({"action": "see", "risk": "low"}, {"action": "see"})
        self.assertEqual(risk, "low")

    def test_rejections(self):
        self.bad("tap", "Action must be a JSON object.")
        self.bad({}, "The action field must be a string.")
        self.bad({"action": "fly"}, 'Unknown action "fly".')
        self.bad({"action": "tap", "target": "Wi-Fi", "bogus": 1}, 'Action has an unknown field "bogus".')
        self.bad({"action": "see", "x": 1}, 'Action has an unknown field "x".')
        self.bad({"action": "tap", "x": 10}, "Give both x and y for a coordinate action.")
        self.bad({"action": "tap", "target": "A", "x": 1, "y": 2}, "Use either x and y, or target. Do not use both.")
        self.bad({"action": "tap"}, "Give x and y, or give target.")
        self.bad({"action": "tap", "x": 10, "y": 20, "target": None}, "Use either x and y, or target. Do not use both.")
        self.bad({"action": "tap", "x": "10", "y": 20}, "x must be a number.")
        self.bad({"action": "tap", "x": True, "y": 20}, "x must be a number.")
        self.bad({"action": "tap", "x": 20001, "y": 20}, "x must be between 0 and 20000.")
        self.bad({"action": "tap", "target": 5}, "target must be a string.")
        self.bad({"action": "tap", "target": "   "}, "target must be 1 to 300 characters.")
        self.bad({"action": "tap", "target": "x" * 301}, "target must be 1 to 300 characters.")
        self.bad({"action": "tap", "target": "A", "risk": "extreme"}, 'risk must be "low", "normal", or "high" when present.')
        self.bad({"action": "tap", "target": "Like", "count": 0}, "count must be between 1 and 1000.")
        self.bad({"action": "tap", "target": "Like", "count": 1001}, "count must be between 1 and 1000.")
        self.bad({"action": "tap", "target": "Like", "count": 2.5}, "count must be a whole number.")
        self.bad({"action": "tap", "target": "Like", "count": "5"}, "count must be a number.")
        self.bad({"action": "tap", "target": "Like", "count": True}, "count must be a number.")
        self.bad({"action": "tap", "target": "Like", "intervalMs": 9}, "intervalMs must be between 10 and 60000.")
        self.bad({"action": "tap", "target": "Like", "intervalMs": 60001}, "intervalMs must be between 10 and 60000.")
        self.bad({"action": "tap", "target": "Like", "intervalMs": 100.5}, "intervalMs must be a whole number.")
        self.bad({"action": "doubleTap", "target": "A", "count": 3}, 'Action has an unknown field "count".')
        self.bad({"action": "doubleTap", "target": "A", "intervalMs": 200}, 'Action has an unknown field "intervalMs".')
        self.bad({"action": "longPress", "target": "A", "count": 3}, 'Action has an unknown field "count".')
        self.bad({"action": "longPress", "target": "A", "ms": 50}, "ms must be between 100 and 10000.")
        self.bad({"action": "longPress", "target": "A", "ms": 800.5}, "ms must be a whole number.")
        self.bad({"action": "typeText"}, "text must be a string.")
        self.bad({"action": "typeText", "text": ""}, "text must not be empty unless submit is true.")
        self.bad({"action": "typeText", "text": "a" * 2001}, "text must be 2000 characters or fewer.")
        self.bad({"action": "typeText", "text": "hi", "submit": "yes"}, "submit must be true or false.")
        self.bad({"action": "pressKey"}, "key must be a string.")
        self.bad({"action": "pressKey", "key": "x" * 25}, "key must be 1 to 24 characters.")
        self.bad({"action": "drag", "from": {"x": 1, "y": 2}}, "to must be an object with x and y.")
        self.bad({"action": "drag", "from": {"x": 1}, "to": {"x": 1, "y": 2}}, "from.y is required.")
        self.bad({"action": "drag", "from": {"x": 1, "y": 2, "z": 3}, "to": {"x": 1, "y": 2}},
                 'Action has an unknown field "z".')
        self.bad({"action": "swipe", "direction": "diagonal", "distance": 100}, "direction must be")
        self.bad({"action": "swipe", "direction": "up", "distance": 5}, "distance must be between 10 and 5000.")
        self.bad({"action": "swipe", "direction": "up", "distance": 100, "ms": 50}, "ms must be between 100 and 5000.")
        self.bad({"action": "pinch", "center": {"x": 1, "y": 2}, "scale": 9}, "scale must be between 0.2 and 5.")
        self.bad({"action": "scroll", "direction": "down", "amount": 10}, "amount must be between 20 and 5000.")
        self.bad({"action": "scroll", "direction": "down", "amount": 500, "ms": 100}, 'Action has an unknown field "ms".')
        self.bad({"action": "wait", "ms": -1}, "ms must be between 0 and 10000.")
        self.bad({"action": "wait", "ms": 10000.5}, "ms must be a whole number.")
        self.bad({"action": "done"}, "summary must be a string.")
        self.bad({"action": "done", "summary": ""}, "summary must be 1 to 8000 characters.")

    def test_reply_parsing(self):
        parsed, err = sa.parse_model_reply('```json\n{"thought":"x","action":{"action":"tap","target":"Wi-Fi"}}\n```')
        self.assertIsNone(err)
        self.assertEqual(parsed["action"], {"action": "tap", "target": "Wi-Fi"})
        parsed, err = sa.parse_model_reply('Sure! {"action":{"action":"wait","ms":5}} hope this helps')
        self.assertIsNone(err)
        self.assertEqual(parsed["action"], {"action": "wait", "ms": 5})
        parsed, err = sa.parse_model_reply('{"thought":"t","action":"pressKey","key":"home"}')
        self.assertIsNone(err)
        self.assertEqual(parsed["action"], {"action": "pressKey", "key": "home"})
        parsed, err = sa.parse_model_reply('[1,2,3]')
        self.assertIsNone(parsed)
        self.assertTrue(err)
        parsed, err = sa.parse_model_reply('{"thought":"no action here"}')
        self.assertIsNone(parsed)
        self.assertIn('Missing "action" object', err)

    def test_risk_heuristics(self):
        action, risk_level, err = sa.validate_action({"action": "tap", "target": "Pay now"})
        self.assertIsNone(err)
        risk = sa.assess_risk(action, risk_level, None)
        self.assertTrue(risk["required"])
        self.assertIn("payment", " ".join(risk["reasons"]))
        action, risk_level, err = sa.validate_action({"action": "tap", "target": "Wi-Fi"})
        self.assertFalse(sa.assess_risk(action, risk_level, None)["required"])
        action, risk_level, err = sa.validate_action({"action": "tap", "target": "Wi-Fi", "risk": "high"})
        risk = sa.assess_risk(action, risk_level, None)
        self.assertTrue(risk["required"])
        self.assertIn("high risk", " ".join(risk["reasons"]))
        action, risk_level, err = sa.validate_action({"action": "typeText", "text": "x", "submit": True})
        self.assertTrue(sa.assess_risk(action, risk_level, None)["required"])
        action, risk_level, err = sa.validate_action({"action": "tap", "target": "Wi-Fi"})
        risk = sa.assess_risk(action, risk_level, {"required": True, "reasons": ["Changes a setting"]})
        self.assertTrue(risk["required"])
        self.assertEqual(risk["reasons"], ["Changes a setting"])
        risk = sa.assess_risk(action, risk_level, {"required": True, "reasons": []})
        self.assertTrue(risk["required"])
        self.assertTrue(risk["reasons"])


# ---------------------------------------------------------------------------
# HTTP API tests
# ---------------------------------------------------------------------------

class HealthTests(BackendTestCase):
    def test_health_reports_ready_model(self):
        fake, base = self.start()
        status, body, _ = http("GET", base + "/health")
        self.assertEqual(status, 200)
        self.assertEqual(body["ok"], True)
        self.assertEqual(body["status"], "ok")
        self.assertEqual(body["provider"], "openrouter")
        self.assertEqual(body["providerReady"], True)
        self.assertEqual(body["model"], "openai/gpt-6.2-sol")
        self.assertEqual(body["vision"], True)
        self.assertEqual(fake.models_requests, 1)
        # Cached: a second call must not hit the model list again.
        http("GET", base + "/health")
        self.assertEqual(fake.models_requests, 1)

    def test_health_with_missing_key(self):
        fake, base = self.start(api_key="")
        status, body, _ = http("GET", base + "/health")
        self.assertEqual(status, 200)
        self.assertEqual(body["ok"], True)
        self.assertEqual(body["providerReady"], False)
        self.assertEqual(body["keyConfigured"], False)
        self.assertIn("OPENROUTER_API_KEY", body["detail"])
        self.assertEqual(fake.models_requests, 0)

    def test_health_with_non_vision_model(self):
        fake, base = self.start(model="vendor/text-only")
        status, body, _ = http("GET", base + "/health")
        self.assertEqual(status, 200)
        self.assertEqual(body["providerReady"], False)
        self.assertEqual(body["vision"], False)
        self.assertIn("does not accept image", body["detail"])

    def test_health_with_unknown_model(self):
        fake, base = self.start(model="vendor/does-not-exist")
        status, body, _ = http("GET", base + "/health")
        self.assertEqual(status, 200)
        self.assertEqual(body["providerReady"], False)
        self.assertIn("not listed", body["detail"])

    def test_health_when_model_list_is_unreachable(self):
        fake, base = self.start()
        fake.models_status = 503
        status, body, _ = http("GET", base + "/health")
        self.assertEqual(status, 200)
        self.assertEqual(body["providerReady"], False)
        self.assertIn("Could not verify", body["detail"])
        self.assertNotIn(TEST_KEY, json.dumps(body))

    def test_auth_token_is_enforced_when_configured(self):
        fake, base = self.start(api_token="shared-token-1234567890")
        status, body, _ = http("GET", base + "/health")
        self.assertErrorResponse(status, body, 401, "UNAUTHORIZED")
        status, body, _ = http("GET", base + "/health", headers={"Authorization": "Bearer wrong-token-000000"})
        self.assertErrorResponse(status, body, 401, "UNAUTHORIZED")
        status, body, _ = http("GET", base + "/health", headers={"Authorization": "Bearer shared-token-1234567890"})
        self.assertEqual(status, 200)
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 401, "UNAUTHORIZED")
        status, body, _ = self.step(base, apk_step_body(),
                                    headers={"Authorization": "Bearer shared-token-1234567890"})
        self.assertEqual(status, 200, body)


class StepTests(BackendTestCase):
    def test_happy_path_and_upstream_payload(self):
        fake, base = self.start()
        fake.queue.append({"content": action_reply({"action": "tap", "target": "Wi-Fi"}, thought="Tap Wi-Fi")})
        status, body, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, body)
        self.assertEqual(body["ok"], True)
        self.assertTrue(body["taskId"].startswith("task_"))
        self.assertEqual(body["step"], 1)
        self.assertEqual(body["maxSteps"], 15)
        self.assertEqual(body["action"], {"action": "tap", "target": "Wi-Fi"})
        self.assertEqual(body["risk"], {"required": False, "reasons": []})
        self.assertEqual(len(fake.chat_requests), 1)
        request = fake.chat_requests[0]
        self.assertEqual(request["path"], "/api/v1/chat/completions")
        self.assertEqual(request["headers"]["authorization"], "Bearer " + TEST_KEY)
        self.assertTrue(request["headers"]["content-type"].startswith("application/json"))
        payload = request["body"]
        self.assertEqual(payload["model"], "openai/gpt-6.2-sol")
        self.assertIs(payload["stream"], False)
        self.assertEqual(payload["max_tokens"], 1024)
        self.assertEqual(payload["response_format"], {"type": "json_object"})
        self.assertNotIn("temperature", payload)
        messages = payload["messages"]
        self.assertEqual(messages[0]["role"], "system")
        self.assertIn("OUTPUT FORMAT", messages[0]["content"])
        last = messages[-1]
        self.assertEqual(last["role"], "user")
        self.assertIsInstance(last["content"], list)
        self.assertEqual(last["content"][0]["type"], "text")
        self.assertEqual(last["content"][1], {"type": "image_url", "image_url": {"url": TINY_IMAGE}})
        text = last["content"][0]["text"]
        self.assertIn("TASK GOAL: Open Wi-Fi settings", text)
        self.assertIn("STEP: 1 of 15", text)
        self.assertIn("SCREEN SIZE (pixels): 1080 x 2400", text)
        self.assertIn('"id":"el-2"', text)
        self.assertIn("OBSERVATION NOTE: Initial screen before the task.", text)
        self.assertNotIn(TEST_KEY, json.dumps(body))

    def test_multi_turn_uses_task_id_and_wait_does_not_count_as_a_step(self):
        fake, base = self.start()
        fake.queue.append({"content": action_reply({"action": "wait", "ms": 300})})
        fake.queue.append({"content": action_reply({"action": "done", "summary": "Wi-Fi is on."})})
        status, first, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, first)
        task_id = first["taskId"]
        # A wait is not a step: the counter stays at 0.
        self.assertEqual(first["step"], 0)
        log = [{"step": 0, "action": "wait", "summary": "Waited 300 ms", "ok": True, "result": "Wait finished."}]
        history = [{"role": "user", "content": "Earlier goal"}, {"role": "assistant", "content": "Earlier answer"}]
        body2 = apk_step_body(task_id=task_id, action_log=log, messages=history,
                              goal="Open Wi-Fi settings")
        status, second, _ = self.step(base, body2)
        self.assertEqual(status, 200, second)
        self.assertEqual(second["taskId"], task_id)
        self.assertEqual(second["step"], 0)
        self.assertEqual(second["action"], {"action": "done", "summary": "Wi-Fi is on."})
        upstream = fake.chat_requests[1]["body"]["messages"]
        self.assertEqual(upstream[1], {"role": "user", "content": "Earlier goal"})
        self.assertEqual(upstream[2], {"role": "assistant", "content": "Earlier answer"})
        text = upstream[-1]["content"][0]["text"]
        self.assertIn("STEP: 1 of 15", text)
        self.assertIn("wait does not count as a step", text)
        self.assertIn("RECENT ACTION LOG", text)
        self.assertIn("Waited 300 ms", text)
        # A finished task cannot be stepped again.
        status, third, _ = self.step(base, apk_step_body(task_id=task_id))
        self.assertErrorResponse(status, third, 409, "TASK_FINISHED")

    def test_step_limit_returns_done_then_finishes(self):
        fake, base = self.start(max_steps=2)
        for x in (540, 541):
            fake.queue.append({"content": action_reply({"action": "tap", "x": x, "y": 600})})
        status, first, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, first)
        task_id = first["taskId"]
        status, second, _ = self.step(base, apk_step_body(task_id=task_id, action_log=[{"action": "tap", "ok": True}]))
        self.assertEqual(status, 200, second)
        self.assertEqual(second["step"], 2)
        self.assertEqual(second["maxSteps"], 2)
        status, third, _ = self.step(base, apk_step_body(task_id=task_id, action_log=[{"action": "tap", "ok": True}]))
        self.assertEqual(status, 200, third)
        self.assertEqual(third["action"]["action"], "done")
        self.assertIn("step limit (2)", third["action"]["summary"])
        self.assertEqual(len(fake.chat_requests), 2)
        status, fourth, _ = self.step(base, apk_step_body(task_id=task_id, action_log=[{"action": "tap", "ok": True}]))
        self.assertErrorResponse(status, fourth, 409, "TASK_FINISHED")

    def test_wait_does_not_use_up_the_step_limit(self):
        fake, base = self.start(max_steps=1)
        fake.queue.append({"content": action_reply({"action": "wait", "ms": 100})})
        fake.queue.append({"content": action_reply({"action": "tap", "x": 10, "y": 20})})
        status, first, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, first)
        self.assertEqual(first["step"], 0)
        task_id = first["taskId"]
        status, second, _ = self.step(base, apk_step_body(task_id=task_id, action_log=[{"action": "tap", "ok": True}]))
        self.assertEqual(status, 200, second)
        self.assertEqual(second["step"], 1)
        self.assertEqual(second["action"], {"action": "tap", "x": 10, "y": 20})
        status, third, _ = self.step(base, apk_step_body(task_id=task_id, action_log=[{"action": "tap", "ok": True}]))
        self.assertEqual(status, 200, third)
        self.assertEqual(third["action"]["action"], "done")
        self.assertIn("step limit (1)", third["action"]["summary"])

    def test_unlimited_steps_by_default(self):
        fake, base = self.start(max_steps=0)
        steps = []
        task_id = ""
        for _ in range(20):
            fake.queue.append({"content": action_reply({"action": "tap", "x": len(steps), "y": 20})})
            status, body, _ = self.step(base, apk_step_body(task_id=task_id, action_log=[{"action": "tap", "ok": True}]))
            self.assertEqual(status, 200, body)
            task_id = body["taskId"]
            steps.append(body["step"])
        self.assertEqual(steps, list(range(1, 21)))
        self.assertEqual(body["maxSteps"], 0)
        self.assertNotIn("step limit", json.dumps(body))

    def test_time_limit_returns_done(self):
        fake, base = self.start(max_steps=0, time_limit=0.3)
        fake.queue.append({"content": action_reply({"action": "tap", "x": 10, "y": 20})})
        fake.queue.append({"content": action_reply({"action": "tap", "x": 10, "y": 20})})
        status, first, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, first)
        task_id = first["taskId"]
        text = fake.chat_requests[0]["body"]["messages"][-1]["content"][0]["text"]
        self.assertIn("TIME LEFT:", text)
        time.sleep(0.35)
        status, second, _ = self.step(base, apk_step_body(task_id=task_id))
        self.assertEqual(status, 200, second)
        self.assertEqual(second["action"]["action"], "done")
        self.assertIn("time limit", second["action"]["summary"])
        self.assertEqual(len(fake.chat_requests), 1)
        status, third, _ = self.step(base, apk_step_body(task_id=task_id))
        self.assertErrorResponse(status, third, 409, "TASK_FINISHED")

    def test_all_action_types_are_returned_with_apk_allowed_keys(self):
        fake, base = self.start()
        cases = [
            ({"action": "see"}, {"action": "see"}),
            ({"action": "tap", "target": "Wi-Fi"}, {"action": "tap", "target": "Wi-Fi"}),
            ({"action": "tap", "x": 540, "y": 600}, {"action": "tap", "x": 540, "y": 600}),
            ({"action": "tap", "target": "Like", "count": 25, "intervalMs": 150},
             {"action": "tap", "target": "Like", "count": 25, "intervalMs": 150}),
            ({"action": "doubleTap", "x": 100, "y": 200}, {"action": "doubleTap", "x": 100, "y": 200}),
            ({"action": "longPress", "target": "Wi-Fi", "ms": 900}, {"action": "longPress", "target": "Wi-Fi", "ms": 900}),
            ({"action": "typeText", "text": "hello", "submit": False}, {"action": "typeText", "text": "hello", "submit": False}),
            ({"action": "pressKey", "key": "back"}, {"action": "pressKey", "key": "back"}),
            ({"action": "drag", "from": {"x": 100, "y": 900}, "to": {"x": 100, "y": 200}, "ms": 400},
             {"action": "drag", "from": {"x": 100, "y": 900}, "to": {"x": 100, "y": 200}, "ms": 400}),
            ({"action": "swipe", "direction": "up", "distance": 400},
             {"action": "swipe", "direction": "up", "distance": 400, "ms": 300}),
            ({"action": "pinch", "center": {"x": 540, "y": 1200}, "scale": 0.5},
             {"action": "pinch", "center": {"x": 540, "y": 1200}, "scale": 0.5}),
            ({"action": "scroll", "direction": "down", "amount": 500},
             {"action": "scroll", "direction": "down", "amount": 500}),
            ({"action": "wait", "ms": 700}, {"action": "wait", "ms": 700}),
            ({"action": "done", "summary": "Finished."}, {"action": "done", "summary": "Finished."}),
        ]
        for sent, expected in cases:
            fake.queue.append({"content": action_reply(sent)})
            status, body, _ = self.step(base, apk_step_body())
            self.assertEqual(status, 200, (sent, body))
            self.assertEqual(body["action"], expected, sent)
            name = expected["action"]
            self.assertLessEqual(set(body["action"]), set(sa.ALLOWED_KEYS[name]))
            self.assertNotIn("risk", body["action"])
            self.assertIsInstance(body["risk"]["required"], bool)
            self.assertIsInstance(body["risk"]["reasons"], list)

    def test_code_fenced_reply_is_accepted(self):
        fake, base = self.start()
        fenced = "```json\n" + action_reply({"action": "scroll", "direction": "down", "amount": 350}) + "\n```"
        fake.queue.append({"content": fenced})
        status, body, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, body)
        self.assertEqual(body["action"], {"action": "scroll", "direction": "down", "amount": 350})

    def test_flattened_reply_is_accepted(self):
        fake, base = self.start()
        fake.queue.append({"content": '{"thought":"tap it","action":"tap","x":10,"y":20}'})
        status, body, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, body)
        self.assertEqual(body["action"], {"action": "tap", "x": 10, "y": 20})

    def test_invalid_action_is_repaired_once(self):
        fake, base = self.start()
        fake.queue.append({"content": action_reply({"action": "tap", "target": "Wi-Fi", "bogus": 1})})
        fake.queue.append({"content": action_reply({"action": "doubleTap", "target": "Wi-Fi"})})
        status, body, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, body)
        self.assertEqual(body["action"], {"action": "doubleTap", "target": "Wi-Fi"})
        self.assertEqual(len(fake.chat_requests), 2)
        repair_messages = fake.chat_requests[1]["body"]["messages"]
        self.assertEqual(repair_messages[-2]["role"], "assistant")
        self.assertIn("bogus", repair_messages[-1]["content"])
        self.assertIn("rejected", repair_messages[-1]["content"])
        self.assertEqual(repair_messages[-1]["role"], "user")
        self.assertEqual(body["step"], 1)

    def test_invalid_action_twice_fails_cleanly_and_rolls_back_step(self):
        fake, base = self.start()
        fake.queue.append({"content": action_reply({"action": "fly"})})
        fake.queue.append({"content": "I cannot do that."})
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 502, "BAD_MODEL_OUTPUT")
        self.assertIn("did not return a valid action", body["error"])
        self.assertEqual(len(fake.chat_requests), 2)
        first_repair = fake.chat_requests[1]["body"]["messages"][-1]["content"]
        self.assertIn('Unknown action "fly"', first_repair)
        # The task is not advanced by a failed model call: supply taskId-less retry and check see is not counted.
        fake.queue.append({"content": action_reply({"action": "see"})})
        status, body, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, body)
        self.assertEqual(body["step"], 0)

    def test_model_reply_without_action_is_repaired(self):
        fake, base = self.start()
        fake.queue.append({"content": "Tap the Wi-Fi row."})
        fake.queue.append({"content": action_reply({"action": "tap", "target": "Wi-Fi"})})
        status, body, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, body)
        self.assertEqual(body["action"], {"action": "tap", "target": "Wi-Fi"})
        repair = fake.chat_requests[1]["body"]["messages"][-1]["content"]
        self.assertIn("not valid JSON", repair)

    def test_model_risk_is_passed_through(self):
        fake, base = self.start()
        fake.queue.append({"content": action_reply({"action": "tap", "target": "Wi-Fi"},
                                                   risk={"required": True, "reasons": ["Changes a network setting"]})})
        status, body, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, body)
        self.assertEqual(body["risk"], {"required": True, "reasons": ["Changes a network setting"]})

    def test_model_high_risk_marker_is_moved_to_top_level_risk(self):
        fake, base = self.start()
        fake.queue.append({"content": action_reply({"action": "tap", "target": "Wi-Fi", "risk": "high"})})
        status, body, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, body)
        self.assertEqual(body["action"], {"action": "tap", "target": "Wi-Fi"})
        self.assertTrue(body["risk"]["required"])
        self.assertIn("high risk", " ".join(body["risk"]["reasons"]))

    def test_step_without_api_key_returns_503(self):
        fake, base = self.start(api_key="")
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 503, "PROVIDER_NOT_CONFIGURED")
        self.assertEqual(len(fake.chat_requests), 0)

    def test_prompt_contains_selections_and_attaches_their_images(self):
        fake, base = self.start()
        fake.queue.append({"content": action_reply({"action": "tap", "target": "Wi-Fi"})})
        selections = [{
            "id": "sel-1", "kind": "element", "title": "Wi-Fi row",
            "description": "The Wi-Fi card in Settings", "selector": "text:Wi-Fi",
            "text": "Wi-Fi", "bounds": {"x": 100, "y": 400, "width": 800, "height": 120},
            "image": TINY_IMAGE,
        }]
        status, body, _ = self.step(base, apk_step_body(selections=selections, allowed_apps=["com.android.settings"]))
        self.assertEqual(status, 200, body)
        content = fake.chat_requests[0]["body"]["messages"][-1]["content"]
        self.assertEqual(len(content), 3)
        self.assertEqual(content[1]["image_url"]["url"], TINY_IMAGE)
        self.assertEqual(content[2]["image_url"]["url"], TINY_IMAGE)
        text = content[0]["text"]
        self.assertIn("USER SELECTIONS", text)
        self.assertIn('"title":"Wi-Fi row"', text)
        self.assertIn('"image":"attached"', text)
        self.assertNotIn(TINY_IMAGE.split(",")[1], text)
        self.assertIn("ALLOWED APPS (stay inside these): com.android.settings", text)
        self.assertIn("2) image of selection sel-1", text)

    def test_without_screenshot_request_is_text_only(self):
        fake, base = self.start()
        fake.queue.append({"content": action_reply({"action": "see"})})
        status, body, _ = self.step(base, apk_step_body(screenshot=False))
        self.assertEqual(status, 200, body)
        content = fake.chat_requests[0]["body"]["messages"][-1]["content"]
        self.assertIsInstance(content, str)
        self.assertIn('{"action":"see"}', content)

    def test_prompt_limits_elements_messages_and_log(self):
        fake, base = self.start()
        fake.queue.append({"content": action_reply({"action": "wait", "ms": 100})})
        elements = [{"id": "el-%d" % i, "role": "button", "text": "Button %d" % i, "desc": "",
                     "viewId": "pkg:id/b%d" % i, "bounds": [0, i * 10, 100, 50],
                     "clickable": True, "editable": False, "scrollable": False}
                    for i in range(1, 161)]
        messages = [{"role": "user" if i % 2 == 0 else "assistant", "content": "turn-%d" % i} for i in range(12)]
        log = [{"step": i, "action": "tap", "summary": "s%d" % i, "ok": True, "result": "r%d" % i} for i in range(1, 21)]
        status, body, _ = self.step(base, apk_step_body(elements=elements, messages=messages, action_log=log))
        self.assertEqual(status, 200, body)
        upstream = fake.chat_requests[0]["body"]["messages"]
        self.assertEqual(len(upstream), 1 + 8 + 1)
        self.assertEqual(upstream[1]["content"], "turn-4")
        self.assertEqual(upstream[8]["content"], "turn-11")
        text = upstream[-1]["content"][0]["text"]
        self.assertIn('"id":"el-140"', text)
        self.assertNotIn('"id":"el-141"', text)
        self.assertIn("r20", text)
        self.assertNotIn("r8", text)

    def test_missing_screenshot_invalid_format_is_rejected(self):
        fake, base = self.start()
        body = apk_step_body()
        body["observation"]["screenshot"] = "http://example.com/screen.jpg"
        status, resp, _ = self.step(base, body)
        self.assertErrorResponse(status, resp, 400, "INVALID_REQUEST")
        self.assertIn("screenshot", resp["error"])


class UpstreamErrorTests(BackendTestCase):
    def test_auth_error_is_mapped_and_key_is_not_leaked(self):
        fake, base = self.start()
        fake.queue.append({"status": 401, "error_json": {"error": {"message": "User not found. Key " + TEST_KEY}}})
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 502, "PROVIDER_AUTH")
        self.assertNotIn(TEST_KEY, json.dumps(body))
        self.assertNotIn("sk-or-", json.dumps(body))

    def test_insufficient_credits(self):
        fake, base = self.start()
        fake.queue.append({"status": 402, "error_json": {"error": {"message": "Insufficient credits"}}})
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 502, "PROVIDER_CREDITS")
        self.assertIn("credits", body["error"])

    def test_rate_limit(self):
        fake, base = self.start()
        fake.queue.append({"status": 429, "error_json": {"error": {"message": "Rate limit exceeded"}}})
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 429, "PROVIDER_RATE_LIMITED")
        self.assertIn("rate limit", body["error"].lower())

    def test_model_not_found(self):
        fake, base = self.start()
        fake.queue.append({"status": 404, "error_json": {"error": {"message": "No endpoints found for model"}}})
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 502, "MODEL_UNAVAILABLE")
        self.assertIn("openai/gpt-6.2-sol", body["error"])

    def test_bad_request_detail_is_returned(self):
        fake, base = self.start()
        fake.queue.append({"status": 400, "error_json": {"error": {"message": "No endpoints found that support image input"}}})
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 502, "PROVIDER_REJECTED")
        self.assertIn("support image input", body["error"])

    def test_server_error(self):
        fake, base = self.start()
        fake.queue.append({"status": 500, "error_json": {"error": {"message": "Internal error"}}})
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 502, "PROVIDER_ERROR")
        self.assertIn("HTTP 500", body["error"])

    def test_200_with_error_object(self):
        fake, base = self.start()
        fake.queue.append({"status": 200, "error_json": {"error": {"message": "Provider returned error", "code": 502}}})
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 502, "PROVIDER_ERROR")
        self.assertIn("Provider returned error", body["error"])

    def test_empty_reply(self):
        fake, base = self.start()
        fake.queue.append({"content": "   "})
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 502, "PROVIDER_EMPTY_RESPONSE")

    def test_truncated_reply(self):
        fake, base = self.start()
        fake.queue.append({"content": "", "finish_reason": "length"})
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 502, "BAD_MODEL_OUTPUT")
        self.assertIn("output tokens", body["error"])

    def test_non_json_upstream_body(self):
        fake, base = self.start()
        fake.queue.append({"status": 200, "raw": b"<html>gateway error</html>"})
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 502, "PROVIDER_ERROR")

    def test_upstream_timeout(self):
        fake, base = self.start(request_timeout=1.0)
        fake.queue.append({"delay": 2.0, "content": action_reply({"action": "see"})})
        started = time.monotonic()
        status, body, _ = self.step(base, apk_step_body(), timeout=10)
        elapsed = time.monotonic() - started
        self.assertErrorResponse(status, body, 504, "PROVIDER_TIMEOUT")
        self.assertLess(elapsed, 1.9)

    def test_unreachable_upstream(self):
        fake, base = self.start()
        # Point the backend at a closed port.
        import socket as _socket
        probe = _socket.socket()
        probe.bind(("127.0.0.1", 0))
        dead_port = probe.getsockname()[1]
        probe.close()
        _, base2 = self.start(base_url="http://127.0.0.1:%d/api/v1" % dead_port,
                              model_check_fail_ttl=0.05, model_check_timeout=1.0)
        status, body, _ = self.step(base2, apk_step_body())
        self.assertErrorResponse(status, body, 502, "PROVIDER_UNREACHABLE")
        self.assertIn("Cannot reach OpenRouter", body["error"])


class CancelTests(BackendTestCase):
    def test_cancel_in_flight_task_returns_409_and_does_not_block(self):
        fake, base = self.start()
        fake.queue.append({"content": action_reply({"action": "wait", "ms": 100})})
        status, first, _ = self.step(base, apk_step_body())
        self.assertEqual(status, 200, first)
        task_id = first["taskId"]

        fake.queue.append({"delay": 1.0, "content": action_reply({"action": "tap", "target": "Wi-Fi"})})
        result = {}

        def slow_step():
            result["response"] = self.step(base, apk_step_body(task_id=task_id), timeout=10)

        worker = threading.Thread(target=slow_step)
        worker.start()
        time.sleep(0.3)
        started = time.monotonic()
        status, body, _ = http("POST", base + "/api/agent/cancel", {"taskId": task_id}, timeout=5)
        cancel_elapsed = time.monotonic() - started
        self.assertEqual(status, 200, body)
        self.assertEqual(body, {"ok": True, "taskId": task_id, "cancelled": True})
        self.assertLess(cancel_elapsed, 0.5)
        worker.join(8)
        self.assertIn("response", result)
        status, body, _ = result["response"]
        self.assertErrorResponse(status, body, 409, "TASK_CANCELLED")
        # The task stays cancelled.
        status, body, _ = self.step(base, apk_step_body(task_id=task_id))
        self.assertErrorResponse(status, body, 409, "TASK_CANCELLED")
        # Cancel is idempotent.
        status, body, _ = http("POST", base + "/api/agent/cancel", {"taskId": task_id})
        self.assertEqual(status, 200)
        self.assertTrue(body["cancelled"])

    def test_parallel_step_for_same_task_is_busy(self):
        fake, base = self.start()
        fake.queue.append({"content": action_reply({"action": "wait", "ms": 100})})
        status, first, _ = self.step(base, apk_step_body())
        task_id = first["taskId"]
        fake.queue.append({"delay": 0.8, "content": action_reply({"action": "wait", "ms": 100})})
        result = {}

        def slow_step():
            result["response"] = self.step(base, apk_step_body(task_id=task_id), timeout=10)

        worker = threading.Thread(target=slow_step)
        worker.start()
        time.sleep(0.25)
        status, body, _ = self.step(base, apk_step_body(task_id=task_id))
        self.assertErrorResponse(status, body, 409, "TASK_BUSY")
        worker.join(8)
        self.assertEqual(result["response"][0], 200, result["response"][1])

    def test_cancel_unknown_task_and_bad_requests(self):
        fake, base = self.start()
        status, body, _ = http("POST", base + "/api/agent/cancel", {"taskId": "task_unknown"})
        self.assertEqual(status, 200, body)
        self.assertEqual(body, {"ok": True, "taskId": "task_unknown", "cancelled": False})
        status, body, _ = http("POST", base + "/api/agent/cancel", {})
        self.assertErrorResponse(status, body, 400, "INVALID_REQUEST")
        status, body, _ = http("POST", base + "/api/agent/cancel", "{not json")
        self.assertErrorResponse(status, body, 400, "INVALID_REQUEST")


class BadRequestTests(BackendTestCase):
    def test_step_validation(self):
        fake, base = self.start()
        cases = [
            ("{not json", 400, "INVALID_REQUEST"),
            ("[1,2,3]", 400, "INVALID_REQUEST"),
            ({}, 400, "INVALID_REQUEST"),
            ({"goal": "x"}, 400, "INVALID_REQUEST"),
            ({"goal": "", "observation": {}}, 400, "INVALID_REQUEST"),
            ({"goal": "x", "observation": "nope"}, 400, "INVALID_REQUEST"),
            ({"goal": "x", "observation": {"screen": {"width": 100}}}, 400, "INVALID_REQUEST"),
            ({"goal": "x", "observation": {"screen": {"width": 100, "height": 200}}}, 200, None),
        ]
        for payload, expected_status, expected_code in cases:
            status, body, _ = self.step(base, payload)
            if expected_code is None:
                self.assertEqual(status, expected_status, body)
            else:
                self.assertErrorResponse(status, body, expected_status, expected_code)
        self.assertEqual(len(fake.chat_requests), 1)

    def test_routing_and_methods(self):
        fake, base = self.start()
        status, body, _ = http("GET", base + "/api/agent/step")
        self.assertErrorResponse(status, body, 405, "METHOD_NOT_ALLOWED")
        status, body, _ = http("POST", base + "/health", {})
        self.assertErrorResponse(status, body, 405, "METHOD_NOT_ALLOWED")
        status, body, _ = http("GET", base + "/nope")
        self.assertErrorResponse(status, body, 404, "NOT_FOUND")
        status, body, _ = http("POST", base + "/nope", {})
        self.assertErrorResponse(status, body, 404, "NOT_FOUND")
        status, body, _ = http("GET", base + "/health?x=1")
        self.assertEqual(status, 200)
        self.assertEqual(len(fake.chat_requests), 0)

    def test_wrong_content_type(self):
        fake, base = self.start()
        status, body, _ = http("POST", base + "/api/agent/step", json.dumps(apk_step_body()),
                               headers={"Content-Type": "text/plain"})
        self.assertErrorResponse(status, body, 415, "UNSUPPORTED_CONTENT_TYPE")

    def test_oversized_body(self):
        fake, base = self.start(max_body_bytes=1000)
        status, body, _ = self.step(base, apk_step_body())
        self.assertErrorResponse(status, body, 413, "PAYLOAD_TOO_LARGE")
        self.assertEqual(len(fake.chat_requests), 0)

    def test_error_responses_never_contain_ok_true(self):
        fake, base = self.start()
        for payload in ("{bad", {"goal": "x"},
                        {"goal": "x", "observation": {"screen": {"width": 1, "height": 1}, "screenshot": "bad"}}):
            status, body, _ = self.step(base, payload)
            self.assertGreaterEqual(status, 400, body)
            self.assertNotEqual(body.get("ok"), True)
            self.assertIsInstance(body.get("error"), str)
            self.assertIsInstance(body.get("code"), str)


# ---------------------------------------------------------------------------
# Configuration / env file
# ---------------------------------------------------------------------------

class FeatureTests(unittest.TestCase):
    def setUp(self):
        self.app = sa.App(sa.Config(api_key="k"))
        self.app.catalog.check = lambda: {"jsonMode": False}
        self.replies = []
        self.original = sa.call_openrouter
        sa.call_openrouter = lambda c, p, t: {"choices": [{"message": {"content": self.replies.pop(0)}}]}
        self.addCleanup(setattr, sa, "call_openrouter", self.original)

    def step(self, reply, task_id=None, log=None, **extra):
        self.replies.append(reply)
        body = apk_step_body(task_id=task_id, action_log=log)
        body.update(extra)
        return self.app.step(body)[1]

    def test_field_validation(self):
        for extra in ({"mode": "x"}, {"maxSteps": 10001}, {"maxSteps": -1}, {"maxSteps": True},
                      {"autoAmount": "yes"}, {"tapIntervalMs": 9}):
            with self.assertRaises(sa.RequestError):
                sa.validate_step_request(dict(apk_step_body(), **extra))
        for value, ok in ((9, False), (10, True), (60000, True), (60001, False)):
            action = {"action": "tap", "x": 1, "y": 1, "count": 1000, "intervalMs": value}
            self.assertEqual(sa.validate_action(action)[2] is None, ok)

    def test_ask_mode_blocks_actions(self):
        tap = action_reply({"action": "tap", "x": 1, "y": 1})
        self.replies.append(tap)
        with self.assertRaises(sa.UpstreamError):
            self.step(tap, mode="ask")

    def test_auto_mode_needs_intent(self):
        tap = {"action": "tap", "x": 1, "y": 1}
        self.replies.append(action_reply(tap))
        out = self.step(json.dumps({"intent": "task", "action": tap}), mode="auto")
        self.assertEqual(out["intent"], "task")
        self.assertTrue(sa.check_mode("auto", "question", {"action": tap}))

    def test_only_successful_progress_counts(self):
        tap = action_reply({"action": "tap", "x": 1, "y": 1})
        task = self.step(tap)["taskId"]
        entry = {"action": "tap", "ok": False}
        self.step(action_reply({"action": "see"}), task, [entry])
        self.assertEqual(self.app._tasks[task].steps, 0)
        self.step(tap, task, [dict(entry, ok=True)])      # see does not count
        self.assertEqual(self.app._tasks[task].steps, 0)
        self.step(tap, task, [dict(entry, ok=True)])
        self.assertEqual(self.app._tasks[task].steps, 1)

    def test_auto_amount_and_default_interval(self):
        reply = json.dumps({"estimatedSteps": 10, "action": {"action": "tap", "x": 1, "y": 1, "count": 5}})
        out = self.step(reply, autoAmount=True, tapIntervalMs=25, maxSteps=0)
        self.assertEqual(out["maxSteps"], 18)
        self.assertEqual(out["action"]["intervalMs"], 25)

    def test_selffix_patch_checks(self):
        import selffix
        src = "def _format_seconds(seconds):\n    return 'a'\n\nX = 1\n"
        new = selffix.check_patch(src, "_format_seconds", "def _format_seconds(seconds):\n    return 'b'")
        self.assertIn("'b'", new)
        self.assertIn("X = 1", new)
        for bad in ("def _format_seconds(seconds):\n    return open('x')",
                    "def _format_seconds(seconds):\n    import os",
                    "def _format_seconds(a):\n    return a", "def _format_seconds(seconds:\n"):
            with self.assertRaises((ValueError, SyntaxError)):
                selffix.check_patch(src, "_format_seconds", bad)
        with self.assertRaises(ValueError):
            selffix.check_patch(src, "scrub", "def scrub():\n    pass")
        self.assertNotIn(TEST_KEY, selffix.redact("token=" + TEST_KEY, sa.scrub))

    def test_selffix_apply_and_reject(self):
        import selffix
        import tempfile
        import types
        source = "def _format_seconds(seconds):\n    return 'a'\n"
        with tempfile.TemporaryDirectory() as tmp:
            module = types.ModuleType("fake")
            module.__file__ = os.path.join(tmp, "server.py")
            module.LOG, module.scrub = logging.getLogger("fake"), sa.scrub
            exec(source, module.__dict__)
            with open(module.__file__, "w") as fh:
                fh.write(source)
            for passes, expected in ((False, "a"), (True, "b")):
                fix = selffix.SelfFix(sa.Config(), module, tester=lambda *a: passes)
                fix._ask = lambda *a: {"code": "def _format_seconds(seconds):\n    return 'b'"}
                fix.fix_server("_format_seconds", "")
                self.assertEqual(module._format_seconds(1), expected)

    def test_app_error_endpoint_validation(self):
        self.assertEqual(self.app.app_error({"type": "app_error", "message": "boom"})[0], 200)
        with self.assertRaises(sa.RequestError):
            self.app.app_error({})


class ConfigTests(unittest.TestCase):
    def test_env_file_is_loaded_and_environment_wins(self):
        import tempfile
        with tempfile.TemporaryDirectory() as tmp:
            env_path = os.path.join(tmp, ".env")
            with open(env_path, "w", encoding="utf-8") as fh:
                fh.write("# comment\nOPENROUTER_API_KEY='sk-or-file-key'\nOPENROUTER_MODEL=\"google/gemini-4-neon\"\n")
                fh.write("export SCREENAGENT_PORT=9999\nSCREENAGENT_MAX_STEPS=7\nSCREENAGENT_TIME_LIMIT_SECONDS=300\nOPENROUTER_TIMEOUT_SECONDS=42\n")
            cfg = sa.Config.from_env({"SCREENAGENT_ENV_FILE": env_path, "OPENROUTER_MODEL": "openai/gpt-6.2-sol"}, tmp)
            self.assertEqual(cfg.api_key, "sk-or-file-key")
            self.assertEqual(cfg.model, "openai/gpt-6.2-sol")
            self.assertEqual(cfg.port, 9999)
            self.assertEqual(cfg.max_steps, 7)
            self.assertEqual(cfg.time_limit, 300.0)
            self.assertEqual(cfg.request_timeout, 42.0)
            self.assertEqual(cfg.base_url, sa.DEFAULT_OPENROUTER_BASE)

    def test_invalid_env_values_are_rejected(self):
        with self.assertRaises(sa.ConfigError):
            sa.Config.from_env({"SCREENAGENT_PORT": "abc", "SCREENAGENT_ENV_FILE": "/nonexistent"}, ".")
        with self.assertRaises(sa.ConfigError):
            sa.Config.from_env({"OPENROUTER_BASE_URL": "ftp://example.com", "SCREENAGENT_ENV_FILE": "/nonexistent"}, ".")
        with self.assertRaises(sa.ConfigError):
            sa.Config.from_env({"SCREENAGENT_MAX_STEPS": "-1", "SCREENAGENT_ENV_FILE": "/nonexistent"}, ".")
        with self.assertRaises(sa.ConfigError):
            sa.Config.from_env({"SCREENAGENT_TIME_LIMIT_SECONDS": "-5", "SCREENAGENT_ENV_FILE": "/nonexistent"}, ".")
        with self.assertRaises(sa.ConfigError):
            sa.Config.from_env({"OPENROUTER_REASONING_EFFORT": "extreme", "SCREENAGENT_ENV_FILE": "/nonexistent"}, ".")

    def test_defaults(self):
        cfg = sa.Config.from_env({"SCREENAGENT_ENV_FILE": "/nonexistent"}, ".")
        self.assertEqual(cfg.host, "127.0.0.1")
        self.assertEqual(cfg.port, 8766)
        self.assertEqual(cfg.model, "openai/gpt-6.2-sol")
        self.assertEqual(cfg.max_steps, 0)
        self.assertEqual(cfg.time_limit, 0.0)
        self.assertEqual(cfg.api_token, "")


# ---------------------------------------------------------------------------
# Optional live test against the real OpenRouter API
# ---------------------------------------------------------------------------

@unittest.skipUnless(os.environ.get("RUN_LIVE_TEST") == "1" and os.environ.get("OPENROUTER_API_KEY"),
                     "set RUN_LIVE_TEST=1 and OPENROUTER_API_KEY to run the live OpenRouter test")
class LiveOpenRouterTest(unittest.TestCase):
    def test_live_health_and_one_step(self):
        cfg = sa.Config.from_env(os.environ, HERE)
        cfg.host = "127.0.0.1"
        cfg.port = 0
        cfg.api_token = ""
        srv = sa.ScreenAgentHTTPServer(cfg)
        thread = threading.Thread(target=srv.serve_forever, kwargs={"poll_interval": 0.05}, daemon=True)
        thread.start()
        base = "http://127.0.0.1:%d" % srv.server_address[1]
        try:
            status, health, _ = http("GET", base + "/health", timeout=15)
            self.assertEqual(status, 200, health)
            print("\n/health:", json.dumps(health))
            self.assertEqual(health["providerReady"], True, health)
            body = apk_step_body(goal="Open the Wi-Fi settings page.")
            body["observation"]["screenshot"] = sample_screenshot()
            started = time.monotonic()
            status, step, _ = http("POST", base + "/api/agent/step", body, timeout=80)
            print("step (%.1fs):" % (time.monotonic() - started), json.dumps(step)[:600])
            self.assertEqual(status, 200, step)
            self.assertIn(step["action"]["action"], sa.ACTION_NAMES)
            self.assertEqual(step["step"], 1)
        finally:
            srv.shutdown()
            srv.server_close()


if __name__ == "__main__":
    unittest.main(verbosity=2)
