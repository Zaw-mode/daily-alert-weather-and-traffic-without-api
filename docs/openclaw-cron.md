# OpenClaw Cron setup (concept)

This project was designed to run with OpenClaw Cron.

## What the cron job does
- Runs daily at 11:00 AM America/Chicago
- Executes a PowerShell script that:
  - fetches weather for Austin + 78617
  - formats the report
  - emails it via Gmail SMTP

## Reminder
Cron jobs run only while the OpenClaw Gateway is running.
If you want it to survive reboots reliably, install the OpenClaw gateway service (Windows scheduled task) as Administrator.
