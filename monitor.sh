
#!/bin/bash

# PulseWatch - Website and Endpoint Uptime Monitor
# Person 1: Core Monitoring Module

URL_FILE="websites.txt"
LOG_DIR="logs"
LOG_FILE="$LOG_DIR/uptime.log"

# Create logs directory if it does not exist
mkdir -p "$LOG_DIR"

# Check whether websites.txt exists
if [ ! -f "$URL_FILE" ]; then
    echo "Error: websites.txt not found!"
    exit 1
fi

# Read each URL from websites.txt
while IFS= read -r URL || [ -n "$URL" ]; do

    # Skip empty lines and comments
    [[ -z "$URL" || "$URL" =~ ^[[:space:]]*# ]] && continue

    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

    # Check URL format
    if [[ ! "$URL" =~ ^https?:// ]]; then
        STATUS="DOWN"
        HTTP_CODE="000"
        RESPONSE_TIME="0.000"

    else
        # Check endpoint using curl
        RESULT=$(curl -L -s -o /dev/null \
            -w "%{http_code} %{time_total}" \
            --connect-timeout 5 \
            --max-time 10 \
            "$URL" 2>/dev/null)

        CURL_EXIT=$?

        HTTP_CODE=$(echo "$RESULT" | awk '{print $1}')
        RESPONSE_TIME=$(echo "$RESULT" | awk '{print $2}')

        # Handle connection failures and timeouts
        if [ "$CURL_EXIT" -ne 0 ]; then
            STATUS="DOWN"
            HTTP_CODE="000"
            RESPONSE_TIME="0.000"

        elif [[ "$HTTP_CODE" =~ ^[0-9]{3}$ ]]; then
            # Classify HTTP responses
            if [ "$HTTP_CODE" -ge 200 ] && [ "$HTTP_CODE" -lt 400 ]; then
                STATUS="UP"
            else
                STATUS="HTTP_ERROR"
            fi

        else
            STATUS="DOWN"
            HTTP_CODE="000"
            RESPONSE_TIME="0.000"
        fi
    fi

    # Generate monitoring log
    LOG_ENTRY="$TIMESTAMP | $URL | $STATUS | HTTP: $HTTP_CODE | Time: $RESPONSE_TIME"

    echo "$LOG_ENTRY" | tee -a "$LOG_FILE"

done < "$URL_FILE"

echo "Monitoring completed."
