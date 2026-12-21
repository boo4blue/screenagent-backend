# Screen Agent - OpenRouter backend for Android + Termux

This folder contains a complete replacement for `~/screenagent/server.py` on your
phone. It connects the **ScreenAgent.apk** (`com.freebuff.screenagent` v1.0) to
an OpenRouter vision model. No PC, Docker, VPS or extra computer is needed.

The server uses **only the Python standard library**. There is nothing to
`pip install`.

---

## 1. What the APK actually does (reverse-engineered from the files)

The APK was inspected with androguard (manifest, resources, DEX bytecode
decompiled to Java). Results:

| Item | Value |
| --- | --- |
| Package / version | `com.freebuff.screenagent`, versionName `1.0`, versionCode `1` |
| SDK | minSdk 26 (Android 8.0), targetSdk 35 |
| Main activity | `com.freebuff.screenagent.MainActivity` (settings, permissions, Start button) |
| Services | `OverlayService` (foreground service: floating button, chat, screen capture via MediaProjection), `AgentAccessibilityService` (reads the accessibility tree, performs gestures, types text, presses keys) |
| Permissions | `INTERNET`, `SYSTEM_ALERT_WINDOW`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_SPECIAL_USE`, `FOREGROUND_SERVICE_MEDIA_PROJECTION`, `POST_NOTIFICATIONS`, `VIBRATE` |
| Accessibility config | `canRetrieveWindowContent=true`, `canPerformGestures=true` |
| Cleartext HTTP | Allowed (`usesCleartextTraffic=true`), so `http://127.0.0.1:8766` works |
| Settings storage | SharedPreferences `screen_agent_settings`: `server_url` (default empty in the original APK; `http://127.0.0.1:8766` in `ScreenAgent-fixed.apk`), `api_token` (optional), `allowed_apps`, `auto_approve` (rebuilt APK only, default false) |
| HTTP client | `HttpURLConnection`; `Accept: application/json`; `Content-Type: application/json; charset=utf-8`; `Authorization: Bearer <api_token>` only when a token is set |
| Timeouts | connect 8 s; read: `/health` 8 s, `/api/agent/step` **75 s**, `/api/agent/cancel` 5 s |
| Streaming | **No.** Plain JSON request and plain JSON response only |
| Transport | No TLS pinning; no certificates bundled |

### Endpoints used by the APK

| Method | Path | Request JSON | Response JSON the app needs |
| --- | --- | --- | --- |
| GET | `/health` | - | `{"ok": true, "provider": "openrouter", "providerReady": true}` (the app shows `Connected. Provider: <provider>` when `ok=true`) |
| POST | `/api/agent/step` | see below | `{"taskId": "...", "step": 1, "maxSteps": 0, "action": {...}, "risk": {"required": false, "reasons": []}}` (`maxSteps` 0 = no limit) |
| POST | `/api/agent/cancel` | `{"taskId": "..."}` | any JSON object (the app ignores it on success) |

On HTTP status >= 400 the app shows `error` from a JSON body
`{"error": "...", "code": "..."}`. A 2xx body must be a JSON object.

### Request body of `POST /api/agent/step`

```json
{
  "taskId": "present from the 2nd step on (it is the id the server returned)",
  "platform": "android",
  "goal": "the user's task text",
  "messages": [{"role": "user|assistant", "content": "earlier chat turns (max 8)"}],
  "selections": [{"id": "sel-1", "kind": "element|region", "title": "...", "description": "...",
                  "selector": "text:...|desc:...|id:...|bounds:l,t,r,b", "text": "...",
                  "bounds": {"x": 0, "y": 0, "width": 0, "height": 0}, "image": "data:image/jpeg;base64,..."}],
  "observation": {
    "app": "package name of the foreground app",
    "screen": {"width": 1080, "height": 2400},
    "visibleText": "text collected from the accessibility tree",
    "note": "what happened before this observation",
    "elements": [{"id": "el-1", "role": "button|text|input|scroll|image|toggle|webview|view",
                  "text": "...", "desc": "...", "viewId": "pkg:id/name",
                  "bounds": [left, top, width, height],
                  "clickable": true, "editable": false, "scrollable": false, "password": true}],
    "screenshot": "data:image/jpeg;base64,... (downscaled to max 1280 px, quality 72; omitted if capture failed)"
  },
  "actionLog": [{"step": 1, "action": "tap", "summary": "...", "ok": true, "result": "..."}],
  "scope": {"allowedApps": ["com.android.settings"]}
}
```

Notes derived from the code: `elements` is capped at 140 nodes; `visibleText` at
6000 chars; coordinates and `bounds` are full screen pixels. Password/secret
fields are already redacted by the app (`"password": true`, `[REDACTED]`, black
boxes in the screenshot).

### Action format the app accepts (`Actions.validate`)

The app validates every returned action and **rejects unknown fields**.

| `action` | Required fields | Optional fields | Limits / notes |
| --- | --- | --- | --- |
| `tap` | `target` OR (`x` + `y`) | `count`, `intervalMs`, `risk` | target 1-300 chars; x, y 0-20000; count whole number 1-1000 (default 1); intervalMs whole number 50-10000 (default 200) |
| `doubleTap` | `target` OR (`x` + `y`) | `risk` | same as tap (no count or intervalMs) |
| `longPress` | `target` OR (`x` + `y`) | `ms`, `risk` | ms whole number 100-10000, default 800 |
| `typeText` | `text` | `submit`, `risk` | text <= 2000 chars; empty only if `submit:true`; sets text of the focused editable field; blocked on password fields |
| `pressKey` | `key` | `risk` | 1-24 chars; supported: enter/return, back/escape/esc, home, recents/appswitch, notifications, quicksettings (Android 12+), powerdialog (Android 12+) |
| `drag` | `from` `{x,y}`, `to` `{x,y}` | `ms`, `risk` | ms 100-10000, default 500 |
| `swipe` | `direction`, `distance` | `ms`, `risk` | direction up/down/left/right; distance 10-5000; ms 100-5000, default 300; finger movement direction |
| `pinch` | `center` `{x,y}`, `scale` | `risk` | scale 0.2-5.0; scale < 1 zooms IN, > 1 zooms OUT |
| `scroll` | `direction`, `amount` | `risk` | direction up/down/left/right; amount 20-5000; page direction (`down` = show lower content) |
| `wait` | `ms` | `risk` | whole number 0-10000 |
| `see` | - | `risk` | re-capture screenshot + observation |
| `done` | `summary` | `risk` | summary 1-500 chars; ends the task and shows the summary |

`tap` can repeat the same tap many times in one step:
`{"action":"tap","target":"Like","count":50,"intervalMs":200}` taps the
same target 50 times with a 200 ms pause between taps. `count` is a whole
number from 1 to 1000 (default 1). `intervalMs` is the pause between taps in
milliseconds, a whole number from 50 to 10000 (default 200). The app does the
whole loop in one step without screenshots between taps, and checks Stop
between taps (the notification **Stop agent** button works while the floating
button is hidden). This needs the rebuilt APK from section 12: older APKs
reject `count` and `intervalMs` as unknown fields.

Target strings are matched by the app against element text, content description
and view id (case-insensitive, partial), or with the prefixes `text:`, `desc:`,
`id:` or `bounds:left,top,right,bottom`.

### Client-side safety already in the APK (kept as is)

* Overlay is hidden while an action runs and a fresh observation is captured after it.
* Password fields: text never leaves the phone, screenshot areas are blacked out, typing is refused.
* Secret patterns (API keys, JWTs, card numbers) are redacted before sending.
* Confirmation dialog before risky actions (payments, deletions, account changes, form submit). In the rebuilt APK the **Auto-approve** switch skips this dialog.
* `allowedApps` scope: the agent stops if another app is in front.
* Stop button cancels the HTTP call and calls `/api/agent/cancel` with the `taskId`.
* Original APK: hard client limit of 40 steps. Rebuilt APK: no client step limit; the task runs until the agent calls `done`, the user taps Stop, or the server time limit (if set) is reached. A `wait` action does not count as a step.
* If the model returns an invalid action, the app stops the task with
  "The server sent an invalid action (...)". That is why the server validates
  and repairs every action before returning it.

The original APK is unchanged. The rebuilt APK in section 12 adds the URL default, the Auto-approve toggle and unlimited steps.

---

## 2. Files and where they go

Put all files in `~/screenagent/` on the phone (same folder as your current
`server.py`):

| File | Purpose |
| --- | --- |
| `server.py` | The complete backend (replaces your placeholder `server.py`) |
| `requirements.txt` | Empty on purpose: standard library only |
| `.env.example` | Configuration template. Copy to `.env` and edit |
| `run.sh` | Start / stop / restart / status / logs helper |
| `test_server.py` | 54 self-tests with a fake OpenRouter (no credits used) |
| `sample_screen.jpg` | Sample screenshot used only by the tests |
| `README.md` | This guide |
| `ScreenAgent-fixed.apk` | Rebuilt APK: server URL pre-filled, auto-approve switch, no client step limit, log Copy button, action checks, stable screen capture (see section 12) |
| `apk_patch/` | Exact smali diffs, manifest diff and the new listener classes used for the rebuilt APK |

---

## 3. Termux installation

```sh
# 1. Packages (python, curl, nano are probably already installed)
pkg update -y && pkg install -y python curl nano

# 2. Go to the folder
cd ~/screenagent

# 3. Keep a backup of your existing server.py (important: preserve your setup)
cp server.py server.py.bak

# 4. Put the new files into ~/screenagent (server.py, requirements.txt, .env.example, run.sh, test_server.py, sample_screen.jpg)
#    (copy them from this chat / the file links I gave you)

# 5. requirements.txt installs nothing, but you can confirm it:
pip install -r requirements.txt

# 6. Create the private config file
cp .env.example .env
chmod 600 .env
nano .env
```

In `nano`, set at least:

```ini
OPENROUTER_API_KEY=sk-or-v1-...your key...
OPENROUTER_MODEL=openai/gpt-6.2-sol
```

Save with `Ctrl+O`, `Enter`, exit with `Ctrl+X`.

Check the configuration and OpenRouter connectivity:

```sh
python3 server.py --check
```

Expected output:

```
Screen Agent backend 1.0.0 - configuration check
  OpenRouter key : configured
  Model          : openai/gpt-6.2-sol
  OpenRouter API : https://openrouter.ai/api/v1
  Listen on      : http://127.0.0.1:8766
  API token      : disabled (local only)
  Max steps      : unlimited
  Time limit     : none
  OpenRouter timeout: 55 s
  Model exists   : yes
  Accepts images : yes
  JSON mode      : supported
RESULT: OK - OpenRouter is reachable and the model accepts images.
```

---

## 4. OpenRouter configuration

1. Create a key at <https://openrouter.ai/keys> and add credits to the account.
2. Put the key only in `~/screenagent/.env` (permissions `600`). Never put it in the app.
3. Choose a model with `OPENROUTER_MODEL`. The server checks that the model is
   listed by OpenRouter and accepts image input before `/health` reports ready.

### Recommended models (prices from OpenRouter's public model list, 2026-12-21)

| Model | Price per 1M tokens (in / out) | Notes |
| --- | --- | --- |
| **`openai/gpt-6.2-sol`** (default) | $2 / $10 | Fast vision model (~13 s per image sample in public Roboflow Vision Evals), strong OCR/JSON, good reasoning. Best balance for the 75 s step timeout. |
| `google/gemini-4-neon` | $3 / $15 | Higher general intelligence index, strong OCR, but slower (~30 s per sample). Still fits the timeout. |
| `google/gemini-4-carbon` | $4 / $20 | Top-tier vision accuracy, slower (~22 s per sample). |
| `openai/gpt-6.3-astra` | $8 / $40 | Flagship, strongest but expensive and slower. |
| `anthropic/claude-haiku-5.5` | $0.10 / $0.50 | Cheap and quick; weaker on complex screens. |
| `openai/gpt-6-luna-pro` | $0.10 / $0.50 | Cheap reasoning variant; weaker vision. |

Rough cost per step with `openai/gpt-6.2-sol`: the request carries one
downscaled screenshot plus the accessibility tree (about 3-8k input tokens)
and a short JSON answer; expect about **$0.01-0.03 per step**, so a 10-step
task costs roughly **$0.10-0.30**. By default a task has no step limit and no time limit. Set `SCREENAGENT_MAX_STEPS` and/or `SCREENAGENT_TIME_LIMIT_SECONDS` in `.env` to cap it.

### Step and time limits (`.env`)

```ini
# 0 = no limit. The task runs until the agent says "done" or you tap Stop.
SCREENAGENT_MAX_STEPS=0
# Optional wall-clock limit per task, in seconds (0 = no limit, max 604800 = 7 days).
# Examples: 600 = 10 min, 3600 = 1 hour.
SCREENAGENT_TIME_LIMIT_SECONDS=0
```

`wait` actions (the agent waiting for a page or animation) do not count as a
step. When a limit is reached, the server returns a `done` action with the
reason, so the app stops the task. Pressing Stop in the app ends a task at any
time.

Changing the model only needs an edit of `.env` and a restart (`sh run.sh restart`).

Optional: `OPENROUTER_REASONING_EFFORT=low` makes reasoning models answer
faster; `OPENROUTER_TIMEOUT_SECONDS` (3-65) caps the OpenRouter call time.
If a model call takes too long the app times out at 75 s; the server stops
waiting at 55 s and returns a clear error instead.

---

## 5. APK settings

Open **Screen Agent** on the phone and fill in:

| Field | Value |
| --- | --- |
| **Server URL** | `http://127.0.0.1:8766` |
| **API token (optional)** | empty, unless you set `SCREENAGENT_API_TOKEN` in `.env`; then type the same value |
| **Allowed apps (optional)** | empty for all apps, or e.g. `com.android.settings,com.android.chrome` |

Then tap **Save & test**. Expected: `Connected. Provider: openrouter (ready)`.

Continue with the on-screen buttons:

1. **Allow overlay** (Display over other apps).
2. **Accessibility service** -> Android Settings -> Accessibility -> Screen Agent -> On.
3. **Allow screen capture** -> Android asks for consent -> Allow.
4. **Start floating button**.

Then tap the floating button (or hold it for chat), type a task in plain
language, and send it. A Stop button and a status card stay visible while the
agent works.

---

## 6. Start and stop

### Foreground (simplest, watch the logs)

```sh
cd ~/screenagent
python3 server.py
```

Stop with `Ctrl+C`.

### Background

```sh
cd ~/screenagent
termux-wake-lock          # stops Android from freezing Termux
sh run.sh start
sh run.sh status
sh run.sh logs
sh run.sh restart
sh run.sh stop
termux-wake-unlock
```

`run.sh` writes `server.log` and `server.pid` in the same folder. The server
listens on `127.0.0.1` only. If port 8766 is busy: `pkill -f "python3 server.py"`
or set another `SCREENAGENT_PORT` in `.env` (and use the same port in the app).

Tips to keep Termux alive in the background:

* Keep the Termux notification ("Acquire wakelock") visible.
* Android Settings -> Apps -> Termux -> Battery -> **Unrestricted** (disable battery optimization).
* The app's own foreground notification keeps the overlay service alive.

---

## 7. Testing

### Self-tests (no API key, no credits, runs on the phone)

```sh
cd ~/screenagent
python3 test_server.py
```

Expected: `Ran 51 tests ... OK (skipped=1)`. The skipped test is the optional
live OpenRouter call. What is covered:

* action validation (valid/invalid cases, all limits and error messages of the APK)
* `/health` (ready, missing key, non-vision model, unknown model, unreachable model list, caching)
* optional shared token (401 without it, 200 with it)
* `/api/agent/step` happy path and the exact upstream OpenRouter payload (model, Bearer header, system prompt, image data URL, JSON mode)
* multi-step tasks (`taskId`, step counter, done closes the task, step limit -> done, 409 afterwards)
* all 12 action types returned with only the APK's allowed keys
* model output in code fences, flattened actions, invalid action repair, double invalid -> 502 `BAD_MODEL_OUTPUT`
* risk pass-through (model `risk.required`, action `risk:"high"`, auto-confirm for `submit:true` and payment/deletion wording)
* cancel during an in-flight step (fast, non-blocking, step returns 409 `TASK_CANCELLED`)
* OpenRouter errors: 401 -> `PROVIDER_AUTH` (key never leaked), 402 credits, 429 rate limit, 404 model, 400 detail, 500, empty reply, truncated reply, non-JSON body, timeout -> 504, unreachable -> `PROVIDER_UNREACHABLE`
* bad requests: invalid JSON, wrong types, bad screenshot, wrong Content-Type (415), oversized body (413), wrong method (405), unknown path (404)
* `.env` loading and validation

### Live OpenRouter call (spends a few cents)

```sh
cd ~/screenagent
RUN_LIVE_TEST=1 OPENROUTER_API_KEY="$(grep '^OPENROUTER_API_KEY=' .env | cut -d= -f2-)" python3 test_server.py LiveOpenRouterTest -v
```

It checks `/health` (model exists + accepts images) and sends one real step
request built like the APK's, then prints the returned action.

### Manual checks on the phone

```sh
curl -s http://127.0.0.1:8766/health
# {"ok": true, "status": "ok", "provider": "openrouter", "providerReady": true, "model": "openai/gpt-6.2-sol", "vision": true, "keyConfigured": true, "detail": "OK"}

# with a shared token:
curl -s -H "Authorization: Bearer YOUR_TOKEN" http://127.0.0.1:8766/health
```

In the app, **Save & test** must show `Connected. Provider: openrouter (ready)`.
If it shows anything else, read the `detail` field from `/health`.

---

## 8. How it works

```
Screen Agent app  --POST /api/agent/step-->  server.py  --HTTPS-->  OpenRouter
   (screenshot + accessibility tree)            |                     (vision model)
                                                |<-- JSON action -----
   <-- validated action {taskId, step, maxSteps, action, risk} --
```

Per step the server:

1. Validates the request shape (goal, observation, screenshot data URL, sizes).
2. Gets or creates the task (`taskId`) and enforces the optional step limit (`maxSteps` > 0) and the optional time limit (`SCREENAGENT_TIME_LIMIT_SECONDS` > 0), returning `done` when either is reached. A `wait` action does not increase the step count.
3. Builds a system prompt (role, output JSON, action reference, targeting rules,
   safety rules) plus a user message with the goal, step number, screen size,
   visible text, compact elements JSON, selections, recent action log and the
   screenshot as an `image_url` data URL.
4. Calls `POST {OPENROUTER_BASE_URL}/chat/completions` (non-streaming, Bearer key,
   `response_format: json_object` when the model supports it, timeout <= 55 s).
5. Parses the reply (`thought`, `action`, `risk`), allowing code fences or a
   flattened object. If the action is invalid, it asks the model once more with
   the exact validation error. If it is still invalid, it returns HTTP 502
   `BAD_MODEL_OUTPUT` — it never returns a made-up action.
6. Adds a server-side risk assessment (mirrors the app's Risk rules and honours
   the model's `risk` hint) and returns the action in the exact format the APK
   validates.

The server keeps only task state (id, step counter, cancel flag) in memory. It
does not store screenshots, screen text or goals on disk, does not log them,
and never logs or returns the API key. It never executes commands from the model;
the only side effect is the OpenRouter HTTP request.

---

## 9. Troubleshooting

| Symptom in the app / curl | Cause and fix |
| --- | --- |
| `Save & test` says `Cannot reach the server...` | Server not running, wrong port, or URL typo. Run `sh run.sh status` and `curl -s http://127.0.0.1:8766/health`. In the app use `http://127.0.0.1:8766` (not https). |
| `Connected. Provider: openrouter (ready)` but the first step fails with `OpenRouter rejected the server's API key` | Wrong/revoked key in `.env`. Re-copy it from <https://openrouter.ai/keys>, then `sh run.sh restart`. |
| `...insufficient credits` | Add credits in OpenRouter. |
| `...model X is not available` / `/health` says `not listed` | Typo in `OPENROUTER_MODEL`. Use exactly `openai/gpt-6.2-sol`. |
| `/health` says `Could not verify the model` | Phone has no internet or OpenRouter is unreachable. Check `curl -s -o /dev/null -w "%{http_code}\n" https://openrouter.ai/api/v1/models` (expect `200`). |
| `...does not accept image input` | Pick a vision model (see table). |
| `OpenRouter rate limit reached` | Wait a moment and retry; or switch to a cheaper/less busy model. |
| `OpenRouter did not answer in time` | Model too slow for the 75 s limit. Use `openai/gpt-6.2-sol`, set `OPENROUTER_REASONING_EFFORT=low`, or lower `OPENROUTER_MAX_TOKENS`. |
| `The AI model did not return a valid action` | The model produced invalid JSON twice. Retry; if it repeats, switch model (e.g. `google/gemini-4-neon`) and send the server log. |
| `The server sent an invalid action (...)` | The app rejected the action. This should not happen because the server uses the same validation rules; if it does, save the log line from `server.log`. |
| `Unauthorized` | `SCREENAGENT_API_TOKEN` is set in `.env` but the app's **API token** field is empty or different. Use the same value or clear both. |
| `Port 8766 is already in use` | An older server is running: `pkill -f "python3 server.py"`, then `sh run.sh start`. Or change `SCREENAGENT_PORT`. |
| `the current app is not in the allowed app list` | Clear **Allowed apps** in the app or switch back to an allowed app. |
| Task runs too long / never stops | Tap Stop in the app, or set `SCREENAGENT_TIME_LIMIT_SECONDS=600` (10 min) or `SCREENAGENT_MAX_STEPS=30` in `.env`, then `sh run.sh restart`. Both default to 0 (no limit). |
| Task stops by itself while the phone is idle | Enable Termux wakelock and set battery usage to Unrestricted. |

Log file: `~/screenagent/server.log` (INFO lines per request and per model call;
no key, screenshot or screen text).

---

## 10. Security summary

* API key lives only in `~/screenagent/.env` (`chmod 600`) or the process environment; never in the APK, logs or responses.
* Server binds `127.0.0.1` by default; do not expose it to the internet. If you change `SCREENAGENT_HOST`, also set `SCREENAGENT_API_TOKEN`.
* Optional Bearer token is compared in constant time (`hmac.compare_digest`).
* All request fields are validated and size-limited (body 4 MB, screenshot 3.5 MB, 140 elements, 8 chat messages, 12 log entries, 4 selections).
* Actions are restricted to the 12 accessibility actions above; nothing from the model reaches a shell.
* Upstream error details are scrubbed of `sk-or-...`, `Bearer ...` and JWT-like strings before logging or returning.
* Unknown paths, methods and content types are rejected with JSON errors.

---

## 11. What was verified and what was not

Verified in this workspace (Linux, Python 3.12):

* The APK was decoded; every schema and rule above comes from the DEX/manifest, not guesses.
* `python3 -m py_compile` succeeds.
* `python3 test_server.py`: `Ran 54 tests ... OK (skipped=1)` - 53 tests pass and the 1 live test is skipped without a key.
* `sh run.sh start/status/logs/stop` works, and a real request to
  `https://openrouter.ai/api/v1/models` confirmed `openai/gpt-6.2-sol` exists
  and accepts images (`/health` returned `providerReady: true`).
* A real step request reached OpenRouter; with an invalid key OpenRouter
  answered 401 and the server returned 502 `PROVIDER_AUTH` without leaking the key.

Not verified here (no OpenRouter credits/key and no Android device in this workspace):

* A real model's action quality on your phone's screens (the HTTP contract, request
  building, response parsing, validation and error paths are tested, but no
  paid completion was run).
* Installing the APK and operating it on your device. Follow section 5 and use
  the app's own log screen ("Log" in the chat panel) plus `server.log` if
  anything behaves unexpectedly.

---

## 12. Rebuilt APK (`ScreenAgent-fixed.apk`)

The original APK was kept exactly as it was. `ScreenAgent-fixed.apk` is the
same app with these changes:

1. **Server URL pre-filled**: `Settings.serverUrl()` asks SharedPreferences for
   `server_url` with an empty default `""`; that default is now
   `http://127.0.0.1:8766` (and the unused `DEFAULT_SERVER_URL` constant too).
   A saved value from the app still wins.
2. **Auto-approve switch**: a new switch under **Connection & scope**:
   "Auto-approve risky actions (no confirm dialog)". It is saved at once in
   SharedPreferences as `auto_approve` (default off). When it is on,
   `OverlayService.requestConfirmation()` returns APPROVE at once and no
   confirmation card is shown. The server risk value is still sent and logged.
3. **No client step limit**: the hidden 40-step safety cap in `AgentRunner` is
   gone. A task runs until the agent calls `done`, the user taps Stop, the
   server time limit (if set) is reached, or an error occurs.
4. **Unlimited step display**: the app accepts `maxSteps: 0` (no limit) from
   the server. The HUD and chat subtitle show `Step N` without `/0`.
5. Safety text in the main screen updated for the new behavior.
6. **Repeated tap**: `tap` accepts two optional extra fields, `count` (whole
   number 1-1000, default 1) and `intervalMs` (pause between taps in ms,
   whole number 50-10000, default 200). `AgentRunner.tapAction()` loops the
   taps at the resolved point, checks Stop between taps (in 80 ms chunks
   during long pauses), and reports e.g. `Tapped "Like" 50 times (every
   200 ms)`. `Actions.describe()` shows `Tap "Like" x50` on the HUD and the
   confirmation card. `doubleTap` and `longPress` do not accept these fields.
7. **Copy log button**: the log view header has a **Copy** button next to
   **Clear**. It copies the full visible local action log to the Android
   clipboard as plain text named `Screen Agent log` and shows the toast
   `Log copied`. New listener class `CopyLogClickListener` and new method
   `ChatPanel.copyLog()`.
8. **Action checks and detailed errors**: every log entry now shows a check
   line: `Check OK`, `Check FAILED` or `Check DENIED`. Log text limits are
   larger (summary 600, result 1000 characters). Errors now include details:
   missing target name and hint, tap number / total / coordinates on a blocked
   tap, exception class and message, server request failure reason, and
   gesture-specific hints. Task errors are logged even before a `taskId`
   exists (`Task stopped with an error.` plus the detailed reason).
9. **Screen capture stays on**: resizing capture after rotation or a screen
   size change now calls `VirtualDisplay.resize()` and `setSurface()` instead
   of a second `MediaProjection.createVirtualDisplay()`. Android 14+ rejects
   that second call, which broke capture after a size change. A screen wake
   lock (`ScreenAgent:capture`, `SCREEN_BRIGHT_WAKE_LOCK`) keeps the screen on
   while capture is ready or a task is active. This adds one normal permission,
   `android.permission.WAKE_LOCK`.
10. **No false "Stopped by user"**: when Android stops screen capture, the task
    now ends with the detailed error `Screen capture stopped. Allow screen
    capture again, then send the task again.` instead of `Stopped by user.`,
    and Screen Agent opens the capture consent screen again automatically.
    Tapping the floating button while a task runs now opens the chat panel
    instead of stopping the task. The chat Stop button, HUD Stop button, menu
    Stop button and notification Stop action still stop a task.
11. **Capture-start crash and accessibility badge**: fixed the crash when screen
    capture starts. The wake-lock hook added to `OverlayService.refreshForeground()`
    used a register that held an object on one branch and a number on another;
    Android rejected the method when the service loaded. It now uses a separate
    register. `updateWakeLock()` also catches any wake-lock error and acquires the
    lock only when it is not already held. The main screen now also checks
    Android's saved `enabled_accessibility_services` setting, so the Accessibility
    service badge shows On even before the service reconnects (for example right
    after the app restarts).
12. **Interrupted tap loop now stops the task**: if a tap in a repeated tap
    (`count` > 1) is cancelled or blocked (for example by a touch or an app
    change), the task now stops with `Stopped: Tap N of M at (x, y) was cancelled
    or blocked by the system.` instead of sending the failed tap back to the
    model, which could start the tap loop again. Pressing Stop during the loop
    still ends it between taps (in 80 ms chunks).
13. **Check label fix**: the log's check label was inverted. Successful actions
    now show `Check OK: ...` and failed actions show `Check FAILED: ...` (denied
    shows `Check DENIED: ...`). The tap-loop stop message now keeps its summary
    and detail in the right order (`Stopped by user.` / `Stopped during the tap
    loop.`).
14. **Tap-loop stop ends the task immediately**: when the tap loop is stopped
    (Stop button or a capture error), the runner finalizes the stop inside
    `tapAction()` and `runTask()` also aborts right after `executeAction()` if
    `stopRequested` is set or `active` is false. The task no longer logs the
    tap error and then sends another step (the model's `done` step) after the
    stop.
15. **Cancelled taps no longer stop the task**: a tap gesture cancelled or
    blocked by Android (without a Stop press) is now retried up to 3 times
    with a 150 ms gap. Only after all 3 attempts fail does the tap step return
    a normal error to the model, with no automatic `stopWithError` and no stop
    flag. The task ends only on an explicit Stop press or a real capture error.
16. **No automatic stop on capture loss; detailed stop logs**: if Android
    stops screen capture during a task, the task keeps running and the log adds
    a `capture` entry instead of stopping. Stop buttons now call
    `AgentRunner.stopWithSource(String)`, and the stop log line shows the
    source, for example `Stopped. Source: HUD red Stop button.` (also
    `chat Stop button`, `menu Stop button`, `notification Stop button`,
    `Stop button`, `service shutdown`). Log summary and result limits are now
    2000 and 4000 characters.
17. **Confirmation card no longer stops the task**: the card's third button is
    now `Dismiss` and sends `DENY` (the action is denied and the task
    continues). `AgentRunner` also turns `Decision.STOP` into `DENY` when
    `stopRequested` is false. A tap on the card can no longer end the task;
    only a real Stop button (which sets `stopRequested` and `stopSource`) ends
    it.
18. **Detailed logs with user text, screen text and error hints**: each new
    task adds a `user` log entry with the text sent by the user. Every screen
    observation adds a `screen` log entry with the observation note and the
    visible screen text (`visibleText`) the agent reads. Stop logs show the stop
    source; if no Stop button set the flag the line says so and points to check
    capture or the confirmation card. Tap errors say they failed after 3
    attempts.

Exact smali diffs are in `apk_patch/`: `Settings.smali.patch` (URL + auto
approve methods), `AutoApproveListener.smali` (new class),
`CopyLogClickListener.smali` (new class), `Actions.smali.patch`,
`AgentRunner.smali.patch`, `OverlayService.smali.patch`,
`ChatPanel.smali.patch`, `LocalLog.smali.patch`, `MainActivity.smali.patch`,
`OverlayService$1.smali.patch`, `ConfirmCard.smali.patch`,
(url default, Auto-approve switch, accessibility badge fallback),
`ScreenCaptureManager.smali.patch`, `AndroidManifest.xml.patch` (WAKE_LOCK).

Same package `com.freebuff.screenagent`, versionCode 1, versionName 1.0,
activities, services, accessibility config and resources. Permissions are the
same as the original plus one normal permission, `android.permission.WAKE_LOCK`.
Class list: 151 classes (149 original + `AutoApproveListener` +
`CopyLogClickListener`); new methods include `AgentRunner.tapAction()`,
`AgentRunner.stopWithError()`, `OverlayService.updateWakeLock()`,
`ChatPanel.copyLog()` plus new branches in `Actions`, `LocalLog` and
`ScreenCaptureManager`.

### Build and verification

* Tools: apktool 3.0.3, uber-apk-signer 1.3.0, Temurin JRE 17.
* Built: `apktool d` -> smali patches -> `apktool b` -> zipalign -> signed (v2/v3) with the tool's built-in debug key.
* Signer certificate: `CN=Android Debug, OU=Android, O=US, L=US, ST=US, C=US`, SHA-256 `1e08a903aef9c3a721510b64ec764d01d3d094eb954161b62544ea8f187b5953` (the same key as the earlier fixed build, so it installs over that build).
* Checks run on the rebuilt file: signature + zipalign verified; package/version unchanged; one added permission (`WAKE_LOCK`); new dex classes, methods and strings present (`CopyLogClickListener`, `ChatPanel.copyLog`, `AgentRunner.stopWithError`, `OverlayService.updateWakeLock`, `Log copied`, `Check OK:`, `Check FAILED:`, `Check DENIED:`, `Screen capture stopped. Allow screen capture again`, `ScreenAgent:capture`, `enabled_accessibility_services`, `com.freebuff.screenagent/com.freebuff.screenagent.AgentAccessibilityService`). In `AgentRunner.tapAction()`, cancelled taps are retried 3 times with 150 ms gaps (no automatic stop), the stop branches call `finishStopped`, and `runTask()` has an early stop check right after `executeAction()`.
* Not verified: the Copy button, the check lines, the new error text, the wake lock, the capture resize and the automatic capture prompt were not run on a real Android device (no device or emulator in the build environment).
* File: `ScreenAgent-fixed.apk`, 103,041 bytes, SHA-256 `5e7a3b6c3d21c0d09919ae325d264515973c6dabda12cd0e4b2208cf5a178a5e`.

### Install on the phone

The rebuilt APK is signed with a different key than the original APK, so Android
will not install it over the original app.

* From the original Screen Agent app: uninstall it first (Settings -> Apps ->
  Screen Agent -> Uninstall).
* From the earlier `ScreenAgent-fixed.apk` (same debug key): just install the
  new APK over it.

1. Download the new `ScreenAgent-fixed.apk` and open it.
2. Install it. Allow "Install unknown apps" for Files if asked.
3. Open Screen Agent. **Server URL** shows `http://127.0.0.1:8766`.
4. If asked, enable again: Allow overlay -> Accessibility service -> Allow screen capture -> Start floating button.
5. Tap **Save & test**: `Connected. Provider: openrouter (ready)`.
6. The new switch **Auto-approve risky actions** is in the **Connection & scope** card. Turn it on to skip confirmation cards.
7. Send a task. Tap Stop on the overlay (or the floating button) to end it at any time. During a repeated tap loop use the notification **Stop agent** button to stop.

The backend must be the updated `server.py` (unlimited steps by default, waits
not counted, optional time limit). To go back, uninstall this build and install
the original `ScreenAgent.apk`.

## 13. Feature update (chat, task amount, modes, tap speed, self-fix)

1. Long-press a chat message to copy it. Long replies have Show more / Show less.
2. "Max task steps" (0 = forever, max 10000) is sent as `maxSteps`. Only successful, progress-making actions count, confirmed by the next request. `wait`, `see`, failed, denied and identical actions that leave the screen unchanged do not count.
3. "Auto task amount": the model's estimate, plus 50% and 3 steps of headroom, becomes the limit (never above your own number).
4. Mode Ask / Task / Auto. The server blocks actions in Ask mode and until Auto mode has an `intent`.
5. Taps: count 1-1000, interval 10-60000 ms (time between tap starts). Taps are batched up to the system stroke limit, about 1 s per gesture, so Stop stays responsive. There is no automatic repeated-tap brake.
6. Self-fix (`selffix.py`): set `OPENROUTER_CODING_MODEL`; `SCREENAGENT_SELF_FIX=off` disables it. It runs on server exceptions, app errors (`POST /api/agent/error`) and stuck tasks, at most 5 times per server run and 5 minutes apart.
   - Only the parsing and prompt-building functions listed in `selffix.EDITABLE` can be changed. Auth, secrets, validation, risk and Ask blocking cannot.
   - A patch is syntax-checked, tested in a temporary copy, backed up to `server.py.bak`, then hot-reloaded.
   - App causes only write a diff to `selffix_proposals/` for you to review.
   - Error context is scrubbed but can still contain some screen-derived text, which is sent to OpenRouter. The name checks are a guard, not a sandbox.
7. Copy `selffix.py` next to `server.py` when installing.
- `maxSteps` from the app overrides `SCREENAGENT_MAX_STEPS`.

8. Fixed inverted checks left by the section 12 changes: runs stopping after the first action, Stop buttons ignored during a run, wake lock, accessibility status, capture resize and screen log notes.

## 14. Retry build (`ScreenAgent-fixed.apk`, `ec713336`)

Not yet tested on an Android device.

- APK: `ScreenAgent-fixed.apk`, 107,137 bytes, SHA-256 `ec7133363ccfe389aeea1cf7f2ebcb65f70c345cf5427973e1e18603f0d6d1ff`. Same signer as the earlier builds.
- `AgentRunner.smali` changes only. The rebuilt `classes.dex` was checked byte-for-byte against the supplied APK (`86d7b729752f7f838112ada8efc81e24de88c82e4ad6992bb12a375bf6c1815e`).
- `stepWithRetry`: step requests are retried up to 3 times on HTTP 504, HTTP 429, and code `NETWORK`. Waits are 2/4/8 s for 504 and network errors, and 5/10/20 s for 429. Pressing Stop during a wait ends the task. A client read timeout is not retried, to avoid a double-counted step.
- `scopeOk()`: when the accessibility service is null, it waits up to 5 s before it checks the allowed-app list. If the service stays null, the task ends with a message that names the accessibility service. Stop during the wait calls `finishStopped()`.
- Retry log line: `Server problem (CODE). Retry N of 3 in S s.`
