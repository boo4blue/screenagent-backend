package com.freebuff.screenagent;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.content.*;
import android.graphics.Path;
import android.os.*;
import android.text.*;
import android.util.Log;
import android.view.*;
import android.widget.*;
import java.io.OutputStream;
import java.net.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.*;

public final class Extras {
    private static final String TAG = "ScreenAgentExtras";

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences("screen_agent_settings", 0);
    }

    /* ---- request fields ---- */
    public static void decorate(JSONObject request, Context c) {
        try {
            SharedPreferences p = prefs(c);
            request.put("mode", p.getString("mode", "task"));
            request.put("maxSteps", p.getInt("max_steps", 0));
            request.put("autoAmount", p.getBoolean("auto_amount", false));
            request.put("tapIntervalMs", p.getInt("tap_interval_ms", 200));
        } catch (JSONException e) {
            Log.w(TAG, "decorate", e);
        }
    }

    /* ---- settings UI ---- */
    private static TextView label(Context c, String s) {
        TextView t = new TextView(c);
        t.setText(s);
        t.setTextColor(0xffc5cbe0);
        t.setPadding(0, 24, 0, 0);
        return t;
    }

    private static EditText field(Context c, String value, int type) {
        EditText e = new EditText(c);
        e.setInputType(type);
        e.setSingleLine(true);
        e.setText(value);
        e.setTextColor(0xfff2f5ff);
        return e;
    }

    public static void addSettings(final Context c, LinearLayout box) {
        final SharedPreferences p = prefs(c);
        box.addView(label(c, "Mode: Ask (answer only), Task (act), Auto (agent decides)"));
        RadioGroup group = new RadioGroup(c);
        group.setOrientation(0);
        final String[] modes = {"ask", "task", "auto"};
        final String[] names = {"Ask", "Task", "Auto"};
        final int[] ids = new int[3];
        for (int i = 0; i < 3; i++) {
            RadioButton b = new RadioButton(c);
            b.setText(names[i]);
            b.setTextColor(0xfff2f5ff);
            ids[i] = View.generateViewId();
            b.setId(ids[i]);
            group.addView(b);
            if (modes[i].equals(p.getString("mode", "task"))) group.check(ids[i]);
        }
        group.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
            public void onCheckedChanged(RadioGroup g, int id) {
                for (int i = 0; i < 3; i++)
                    if (ids[i] == id) p.edit().putString("mode", modes[i]).apply();
            }
        });
        box.addView(group);

        box.addView(label(c, "Max task steps (0 = forever, up to 10000)"));
        EditText steps = field(c, String.valueOf(p.getInt("max_steps", 0)), InputType.TYPE_CLASS_NUMBER);
        steps.addTextChangedListener(new Watch() {
            public void afterTextChanged(Editable s) {
                try {
                    long v = Long.parseLong(s.toString().trim());
                    p.edit().putInt("max_steps", (int) Math.max(0, Math.min(10000, v))).apply();
                } catch (NumberFormatException ignored) {
                }
            }
        });
        box.addView(steps);

        Switch auto = new Switch(c);
        auto.setText("Auto task amount (the model estimates it)");
        auto.setTextColor(0xfff2f5ff);
        auto.setChecked(p.getBoolean("auto_amount", false));
        auto.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(CompoundButton b, boolean on) {
                p.edit().putBoolean("auto_amount", on).apply();
            }
        });
        box.addView(auto);

        box.addView(label(c, "Default time between taps, seconds (0.01 to 60)"));
        EditText gap = field(c, String.valueOf(p.getInt("tap_interval_ms", 200) / 1000.0),
                InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        gap.addTextChangedListener(new Watch() {
            public void afterTextChanged(Editable s) {
                try {
                    double v = Double.parseDouble(s.toString().trim());
                    if (v > 0) p.edit().putInt("tap_interval_ms",
                            (int) Math.max(10, Math.min(60000, Math.round(v * 1000)))).apply();
                } catch (NumberFormatException ignored) {
                }
            }
        });
        box.addView(gap);
    }

    private abstract static class Watch implements TextWatcher {
        public void beforeTextChanged(CharSequence s, int a, int b, int c) {}
        public void onTextChanged(CharSequence s, int a, int b, int c) {}
    }

    /* ---- chat: long-press copy and show more ---- */
    public static void decorateMessage(View row) {
        if (row instanceof TextView) {
            copyable((TextView) row);
            return;
        }
        if (!(row instanceof LinearLayout)) return;
        LinearLayout box = (LinearLayout) row;
        if (box.getChildCount() != 1 || !(box.getChildAt(0) instanceof TextView)) return;
        final TextView text = (TextView) box.getChildAt(0);
        copyable(text);
        CharSequence s = text.getText();
        int lines = 1;
        for (int i = 0; i < s.length(); i++) if (s.charAt(i) == '\n') lines++;
        if (s.length() <= 600 && lines <= 12) return;
        text.setMaxLines(12);
        text.setEllipsize(TextUtils.TruncateAt.END);
        final TextView more = new TextView(box.getContext());
        more.setText("Show more");
        more.setTextColor(0xff8ab4ff);
        more.setPadding(24, 12, 24, 12);
        more.setOnClickListener(new View.OnClickListener() {
            private boolean open;
            public void onClick(View v) {
                open = !open;
                text.setMaxLines(open ? Integer.MAX_VALUE : 12);
                text.setEllipsize(open ? null : TextUtils.TruncateAt.END);
                more.setText(open ? "Show less" : "Show more");
            }
        });
        box.setOrientation(LinearLayout.VERTICAL);
        box.addView(more);
    }

    private static void copyable(final TextView t) {
        t.setOnLongClickListener(new View.OnLongClickListener() {
            public boolean onLongClick(View v) {
                Context c = v.getContext();
                android.content.ClipboardManager m = (android.content.ClipboardManager) c.getSystemService(Context.CLIPBOARD_SERVICE);
                m.setPrimaryClip(ClipData.newPlainText("Screen Agent message", t.getText().toString()));
                Toast.makeText(c, "Message copied", Toast.LENGTH_SHORT).show();
                return true;
            }
        });
    }

    /* ---- repeated taps ---- */

    /** Returns null if stopped, "!reason" on failure, otherwise the method used. */
    public static String multiTap(AccessibilityService service, AgentRunner runner,
                                  float x, float y, int count, int interval) {
        interval = Math.max(10, Math.min(60000, interval));
        count = Math.max(1, Math.min(1000, count));
        int duration = Math.max(1, Math.min(40, interval / 2));
        // Keep each gesture near 1 s at most so Stop stays responsive.
        int perGesture = Math.max(1, Math.min(GestureDescription.getMaxStrokeCount(), 1000 / interval));
        Path path = new Path();
        path.moveTo(Math.max(0f, x), Math.max(0f, y));
        Handler main = new Handler(Looper.getMainLooper());
        int done = 0;
        int gestures = 0;
        long next = SystemClock.uptimeMillis();
        while (done < count) {
            while (SystemClock.uptimeMillis() < next) {
                if (runner.isStopRequested()) return null;
                Ui.sleepQuietly(Math.min(80, next - SystemClock.uptimeMillis()));
            }
            if (runner.isStopRequested()) return null;
            int n = Math.min(perGesture, count - done);
            GestureDescription.Builder builder = new GestureDescription.Builder();
            for (int i = 0; i < n; i++)
                builder.addStroke(new GestureDescription.StrokeDescription(path, (long) i * interval, duration));
            next = SystemClock.uptimeMillis() + (long) n * interval;
            if (!dispatch(service, main, builder.build(), (long) n * interval + 3000))
                return "!The system cancelled or blocked a gesture after " + done + " of " + count + " taps.";
            done += n;
            gestures++;
        }
        String method = (perGesture > 1 ? "batched, up to " + perGesture + " strokes per gesture, " : "one stroke per gesture, ")
                + gestures + " gestures";
        Log.i(TAG, "multiTap " + count + " x " + interval + " ms: " + method);
        return method;
    }

    private static boolean dispatch(final AccessibilityService service, Handler main,
                                    final GestureDescription gesture, long timeout) {
        final CountDownLatch latch = new CountDownLatch(1);
        final AtomicBoolean ok = new AtomicBoolean(false);
        final Handler handler = main;
        main.post(new Runnable() {
            public void run() {
                boolean started = service.dispatchGesture(gesture, new AccessibilityService.GestureResultCallback() {
                    public void onCompleted(GestureDescription g) {
                        ok.set(true);
                        latch.countDown();
                    }
                    public void onCancelled(GestureDescription g) {
                        latch.countDown();
                    }
                }, handler);
                if (!started) latch.countDown();
            }
        });
        try {
            latch.await(timeout, TimeUnit.MILLISECONDS);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        return ok.get();
    }

    /* ---- app errors and server notices ---- */
    public static void reportError(final Context c, final String message) {
        final String clean = Redactor.clean(message == null ? "unknown error" : message, 500);
        LocalLog.add(c, "", 0, "app_error", "App error", "app_error", clean);
        final String url = Settings.serverUrl(c);
        final String token = Settings.apiToken(c);
        new Thread(new Runnable() {
            public void run() {
                HttpURLConnection h = null;
                try {
                    h = (HttpURLConnection) new URL(url.replaceAll("/+$", "") + "/api/agent/error").openConnection();
                    h.setConnectTimeout(5000);
                    h.setReadTimeout(5000);
                    h.setRequestMethod("POST");
                    h.setDoOutput(true);
                    h.setRequestProperty("Content-Type", "application/json");
                    if (token != null && token.length() > 0)
                        h.setRequestProperty("Authorization", "Bearer " + token);
                    byte[] body = new JSONObject().put("type", "app_error").put("message", clean)
                            .toString().getBytes("UTF-8");
                    OutputStream out = h.getOutputStream();
                    out.write(body);
                    out.close();
                    h.getResponseCode();
                } catch (Exception e) {
                    Log.w(TAG, "error report not sent");
                } finally {
                    if (h != null) h.disconnect();
                }
            }
        }).start();
    }

    public static void notice(OverlayService service, JSONObject response) {
        String n = response.optString("notice", "");
        if (n.length() > 0) service.uiAddLog(n, true);
    }
}
