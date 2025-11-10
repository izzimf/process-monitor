#!/bin/bash

PROCESS_NAME="test"
LOG_FILE="/var/log/monitoring.log"
MONITOR_URL="http://test.com/monitoring/test/api"
PID_FILE="/tmp/${PROCESS_NAME}_last.pid"

pid=$(pgrep -x "$PROCESS_NAME")

if [ -n "$pid" ]; then
    if [ -f "$PID_FILE" ]; then
        last_pid=$(cat "$PID_FILE")
        if [ "$pid" != "$last_pid" ]; then
            echo "$(date '+%Y-%m-%d %H:%M:%S') — Процесс $PROCESS_NAME был перезапущен (PID: $pid)" >> "$LOG_FILE"
        fi
    fi
    echo "$pid" > "$PID_FILE"

    curl -s --max-time 5 "$MONITOR_URL" > /dev/null
    if [ $? -ne 0 ]; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') — Сервер мониторинга недоступен" >> "$LOG_FILE"
    fi
else
    echo "$(date '+%Y-%m-%d %H:%M:%S') — Процесс $PROCESS_NAME не запущен" >> "$LOG_FILE"
fi
