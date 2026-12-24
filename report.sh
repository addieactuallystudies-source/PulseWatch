
#!/bin/bash

# PulseWatch - Monitoring Report

# Find the project directory
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_FILE="$PROJECT_DIR/logs/uptime.log"

echo "=================================="
echo "       PULSEWATCH REPORT"
echo "=================================="

# Check whether log file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "No monitoring log file found."
    echo "Run the monitoring script first."
    exit 0
fi

# Check whether log file is empty
if [ ! -s "$LOG_FILE" ]; then
    echo "Monitoring log is empty."
    exit 0
fi

# Read and calculate statistics
awk -F'|' '
function trim(s) {
    sub(/^[[:space:]]+/, "", s)
    sub(/[[:space:]]+$/, "", s)
    return s
}

{
    if (NF < 5) {
        malformed++
        next
    }

    status = trim($3)
    http = trim($4)
    sub(/^HTTP:[[:space:]]*/, "", http)

    total++

    if (status == "UP")
        success++
    else if (status == "DOWN" || status == "HTTP_ERROR")
        failed++

    if (status == "HTTP_ERROR")
        http_errors++

    if (http == "")
        http = "Unknown"

    codes[http]++
}

END {
    if (total == 0) {
        print "No valid monitoring records found."
        exit
    }

    uptime = (success / total) * 100

    printf "\nTotal Checks       : %d\n", total
    printf "Successful Checks  : %d\n", success
    printf "Failed Checks      : %d\n", failed
    printf "Uptime Percentage  : %.2f%%\n", uptime
    printf "HTTP Errors        : %d\n", http_errors

    print "\nHTTP Status Statistics:"
    for (code in codes)
        printf "HTTP %-10s : %d checks\n", code, codes[code]

    if (malformed > 0)
        printf "\nSkipped Malformed Records: %d\n", malformed
}
' "$LOG_FILE"

echo ""
echo "=================================="
echo "       END OF REPORT"
echo "=================================="
