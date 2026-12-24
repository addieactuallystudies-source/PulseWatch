
#!/bin/bash

# PulseWatch - Cron Automation Setup

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
MONITOR_SCRIPT="$PROJECT_DIR/monitor.sh"

# Check whether monitor.sh exists
if [ ! -f "$MONITOR_SCRIPT" ]; then
    echo "Error: monitor.sh not found."
    echo "Make sure the monitoring script is in the project folder."
    exit 1
fi

# Check whether crontab is available
if ! command -v crontab >/dev/null 2>&1; then
    echo "Error: crontab is not installed."
    exit 1
fi

# Install cron job
install_cron() {
    echo ""
    echo "Choose monitoring interval:"
    echo "1. Every 1 minute"
    echo "2. Every 5 minutes"
    echo "3. Every 15 minutes"
    echo "4. Every hour"

    read -r -p "Enter your choice: " choice

    case "$choice" in
        1) SCHEDULE="* * * * *" ;;
        2) SCHEDULE="*/5 * * * *" ;;
        3) SCHEDULE="*/15 * * * *" ;;
        4) SCHEDULE="0 * * * *" ;;
        *)
            echo "Invalid choice."
            return
            ;;
    esac

    CRON_LINE="$SCHEDULE cd \"$PROJECT_DIR\" && /bin/bash \"$MONITOR_SCRIPT\" >/dev/null 2>&1 # PULSEWATCH_CRON"

    TEMP_FILE=$(mktemp)
    crontab -l 2>/dev/null | grep -v 'PULSEWATCH_CRON' > "$TEMP_FILE"
    echo "$CRON_LINE" >> "$TEMP_FILE"

    if crontab "$TEMP_FILE"; then
        echo "PulseWatch cron job installed successfully."
    else
        echo "Could not install cron job."
    fi

    rm -f "$TEMP_FILE"
}

# View cron job
view_cron() {
    echo ""
    echo "Current PulseWatch cron jobs:"

    if crontab -l 2>/dev/null | grep 'PULSEWATCH_CRON'; then
        echo "Cron job found."
    else
        echo "No PulseWatch cron job installed."
    fi
}

# Remove cron job
remove_cron() {
    TEMP_FILE=$(mktemp)
    crontab -l 2>/dev/null | grep -v 'PULSEWATCH_CRON' > "$TEMP_FILE"

    if crontab "$TEMP_FILE"; then
        echo "PulseWatch cron job removed."
    else
        echo "Could not remove cron job."
    fi

    rm -f "$TEMP_FILE"
}

# Main menu
while true
do
    echo ""
    echo "================================"
    echo "       PULSEWATCH CRON"
    echo "================================"
    echo "1. Install cron job"
    echo "2. View cron job"
    echo "3. Remove cron job"
    echo "4. Exit"
    echo "================================"

    read -r -p "Enter your choice: " option

    case "$option" in
        1) install_cron ;;
        2) view_cron ;;
        3) remove_cron ;;
        4)
            echo "Exiting PulseWatch Cron Setup."
            exit 0
            ;;
        *)
            echo "Invalid choice. Try again."
            ;;
    esac
done
