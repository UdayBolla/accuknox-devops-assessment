#!/usr/bin/env bash

set -u

URL="${1:-http://localhost:4499}"

LOG_FILE="${LOG_FILE:-application-health.log}"

timestamp() {
    date '+%Y-%m-%d %H:%M:%S'
}

if ! command -v curl >/dev/null 2>&1; then
    echo "ERROR: curl is not installed"
    exit 2
fi

HTTP_STATUS=$(curl -L -s -o /dev/null \
    --connect-timeout 5 \
    --max-time 10 \
    -w "%{http_code}" \
    "$URL" || true)

if [[ "$HTTP_STATUS" =~ ^2[0-9][0-9]$ ]]; then
    STATUS="UP"
    RESULT=0
else
    STATUS="DOWN"
    RESULT=1
fi

MESSAGE="[$(timestamp)] URL=$URL STATUS=$STATUS HTTP_STATUS=$HTTP_STATUS"

echo "$MESSAGE" | tee -a "$LOG_FILE"

exit "$RESULT"
