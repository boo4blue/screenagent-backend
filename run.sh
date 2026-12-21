#!/usr/bin/env sh
# Small helper to run the Screen Agent backend in the background on Termux.
# Usage: sh run.sh start|stop|restart|status|logs|check

cd "$(dirname "$0")" || exit 1

PIDFILE="$PWD/server.pid"
LOGFILE="$PWD/server.log"
PYTHON="${PYTHON:-python3}"

is_running() {
    [ -f "$PIDFILE" ] || return 1
    pid="$(cat "$PIDFILE" 2>/dev/null)"
    [ -n "$pid" ] || return 1
    kill -0 "$pid" 2>/dev/null
}

case "$1" in
    start)
        if is_running; then
            echo "Already running (PID $(cat "$PIDFILE"))."
            exit 0
        fi
        rm -f "$PIDFILE"
        nohup "$PYTHON" server.py >> "$LOGFILE" 2>&1 &
        echo $! > "$PIDFILE"
        sleep 1
        if is_running; then
            echo "Started Screen Agent backend (PID $(cat "$PIDFILE")). Log: $LOGFILE"
            echo "Health check: curl -s http://127.0.0.1:8766/health"
        else
            echo "Failed to start. Last log lines:"
            tail -n 20 "$LOGFILE" 2>/dev/null
            rm -f "$PIDFILE"
            exit 1
        fi
        ;;
    stop)
        if is_running; then
            pid="$(cat "$PIDFILE")"
            kill "$pid" 2>/dev/null
            sleep 1
            if is_running; then kill -9 "$pid" 2>/dev/null; fi
            rm -f "$PIDFILE"
            echo "Stopped."
        else
            rm -f "$PIDFILE"
            echo "Not running (no live PID in server.pid)."
        fi
        ;;
    restart)
        sh "$0" stop
        sh "$0" start
        ;;
    status)
        if is_running; then
            echo "Running (PID $(cat "$PIDFILE"))."
        else
            echo "Stopped."
            exit 1
        fi
        ;;
    logs)
        tail -n 60 "$LOGFILE" 2>/dev/null || echo "No log file yet."
        ;;
    check)
        "$PYTHON" server.py --check
        ;;
    *)
        echo "Usage: sh run.sh start|stop|restart|status|logs|check"
        exit 2
        ;;
esac
