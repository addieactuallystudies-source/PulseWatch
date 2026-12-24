# PulseWatch — Website and Endpoint Uptime Monitor

## Introduction
PulseWatch is a Bash-based monitoring system that checks whether websites and endpoints are available. It records monitoring results and generates reports to help users understand website availability.

## Objectives
- Monitor website availability.
- Identify successful and failed requests.
- Record HTTP status codes and response times.
- Generate uptime reports.
- Automate monitoring using cron jobs.

## Features
- Website availability monitoring.
- HTTP status code checking.
- Response time recording.
- Automatic log generation.
- Uptime percentage calculation.
- HTTP error statistics.
- Cron-based monitoring automation.

## Technologies Used
- Bash scripting
- Linux
- curl
- awk
- Cron
- GitHub

## Project Structure

```text
PulseWatch/
│
├── monitor.sh
├── websites.txt
├── report.sh
├── cron_setup.sh
├── README.md
│
└── logs/
    └── uptime.log
```

## How It Works

### 1. Website Monitoring
The monitoring script reads website URLs from `websites.txt`, checks their availability using curl, and records the results in `logs/uptime.log`.

### 2. Report Generation
The reporting script reads the monitoring log and calculates:
- Total checks
- Successful checks
- Failed checks
- Uptime percentage
- HTTP error statistics

### 3. Automation
The cron setup script allows users to schedule monitoring at different intervals, view existing monitoring jobs, and remove them.

## Execution

Run the monitoring script:

```bash
bash monitor.sh
```

Generate the report:

```bash
bash report.sh
```

Configure automated monitoring:

```bash
bash cron_setup.sh
```

**Note:** Cron automation requires a Linux environment with cron and crontab available.

## Team Contributions

**Person 1 — Monitoring Module**
- Website monitoring
- HTTP status checking
- Response time measurement
- Log generation

**Person 2 — Reporting, Automation and Documentation**
- Uptime report generation
- Cron automation setup
- Project documentation

## Conclusion
PulseWatch provides a simple way to monitor website availability, record monitoring results, generate uptime reports, and automate repeated monitoring tasks using Bash scripting.
