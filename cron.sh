#!/bin/bash
find /var/log/my_system_reports -type f -name "system_report_*.txt" -mtime +7 -exec rm -f {} \; \
    && echo "INFO: Old reports cleaned up (if any)" \
    || echo "ERROR: Failed to delete old reports"

    