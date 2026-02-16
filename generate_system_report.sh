#!/bin/bash
    
REPORT_DIR="/var/log/my_system_reports"
SCRIPT_LOG="/var/log/system_report_script.log"
TIMESTAMP=$(date +%Y%m%d%H%M%S)
REPORT_FILE="$REPORT_DIR/system_report_$TIMESTAMP.txt"

if ! touch "$SCRIPT_LOG" &>/dev/null; then
    echo " Permission denied to write log file: $SCRIPT_LOG"
    echo " Please run the script with sudo or change the log path."
    exit 1
fi

log_action() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$SCRIPT_LOG"
}

if [ ! -d "$REPORT_DIR" ]; then
    mkdir -p "$REPORT_DIR" 2> /dev/null
    if [ $? -ne 0 ]; then
        log_action " Failed to create report directory: $REPORT_DIR. Permission denied or other issue."
        exit 1
    else
        log_action " Created report directory: $REPORT_DIR"
    fi
else
    log_action " Using existing directory: $REPORT_DIR"
fi

touch "$REPORT_FILE"
if [[ $? -ne 0 ]]; then
    echo " Failed to create report file: $REPORT_FILE"
    log_action "ERROR: Cannot create report file"
    exit 1
fi
log_action "INFO: Created report file $REPORT_FILE"

echo " Generating system report at $REPORT_FILE..."

{
    echo "===== Hostname ====="
    hostname || log_action "ERROR: Failed to get hostname"

    echo -e "\n===== Kernel Version ====="
    uname -r || log_action "ERROR: Failed to get kernel version"

    echo -e "\n===== OS Details ====="
    cat /etc/os-release || log_action "ERROR: Failed to get OS details"

    echo -e "\n===== Current Date/Time ====="
    date || log_action "ERROR: Failed to get date/time"

    echo -e "\n===== Uptime ====="
    uptime || log_action "ERROR: Failed to get uptime"

    echo -e "\n===== Logged-in Users ====="
    who || log_action "ERROR: Failed to get logged-in users"

    echo -e "\n===== Disk Usage ====="
    df -h || log_action "ERROR: Failed to get disk usage"

    echo -e "\n===== Memory and Swap Usage ====="
    free -h || log_action "ERROR: Failed to get memory/swap usage"

    echo -e "\n===== Top 5 CPU-Consuming Processes ====="
    ps aux --sort=-%cpu | head -n 6 || log_action "ERROR: Failed to get top CPU processes"

    echo -e "\n===== Network Interfaces ====="
    ip -brief a || log_action "ERROR: Failed to get network info"
} >> "$REPORT_FILE"

log_action "INFO: Collected system info (with error checks)"

find "$REPORT_DIR" -type f -name "system_report_*.txt" -mtime +7 -exec rm -f {} \; \
    && log_action "INFO: Old reports cleaned up (if any)" \
    || log_action "ERROR: Failed to delete old reports"

echo " System report generated successfully!"
log_action "INFO: Report generation completed"
exit 0