# System Report Generator

## Overview

The `generate_system_report.sh` script is designed to generate a comprehensive system report, capturing various system metrics and information. This includes details such as hostname, kernel version, OS details, current date/time, uptime, logged-in users, disk usage, memory and swap usage, top CPU-consuming processes, and network interfaces.

## Usage

To run the script, execute the following command:

```bash
sudo bash generate_system_report.sh
```

### Requirements

- The script must be run with `sudo` privileges to ensure it can access all necessary system information and write logs.
- Ensure that the `/var/log/my_system_reports` directory is writable or change the `REPORT_DIR` variable in the script to a directory where you have write permissions.

## Features

- **Logging**: The script logs its actions and any errors encountered to `/var/log/system_report_script.log`.
- **Automatic Cleanup**: Old reports older than 7 days are automatically deleted to save space.

## Error Handling

The script includes error handling for various operations, such as creating directories and files, and logs any issues encountered during execution.

## Author

This script was developed as part of the eSpace DevOps Internship Submissions 2025.

## Cron Scheduling

To automate the generation of system reports on a weekly basis, you can schedule the script to run every Sunday at midnight by adding the following line to your crontab:

```bash
0 0 * * 0 /usr/bin/sudo /bin/bash /path/to/generate_system_report.sh
```

### Adding to Crontab

1. Open the crontab editor by running:
   ```bash
   crontab -e
   ```
2. Add the cron job line at the end of the file.
3. Save and exit the editor.

Make sure to replace `/path/to/generate_system_report.sh` with the actual path to the script.

## Examples

### Generated Report

A typical generated report might look like this:

```
===== Hostname =====
my-server

===== Kernel Version =====
5.4.0-42-generic

===== OS Details =====
NAME="Ubuntu"
VERSION="20.04.1 LTS (Focal Fossa)"
...
```

### Log File

The log file records actions and errors, for example:

```
2023-10-01 00:00:01 - INFO: Created report file /var/log/my_system_reports/system_report_20231001000001.txt
2023-10-01 00:00:01 - INFO: Collected system info (with error checks)
2023-10-01 00:00:01 - INFO: Old reports cleaned up (if any)
```
