# Daily Alert for Weather and Traffic (No API Key Required)

A small, copyable project that sends a **daily email** with:
- **Weather** for **Austin, TX** and **ZIP 78617 (Del Valle, TX)**
- A **traffic section** (Austin/78617 area) with quick links (and optionally a richer summary)

This is designed to run on **Windows** using **OpenClaw Cron** and free data sources.

> No paid weather API key required.

## What you get

- A scheduled **11:00 AM (America/Chicago)** job that builds a report and emails it.
- Weather from **Open‑Meteo** (free, no key).
- Email sending through **Gmail SMTP** using a **Google App Password** (not your main password).

## Repository layout

- `scripts/send_gmail.ps1` — SMTP email sender (Gmail) using env vars.
- `scripts/run_test_report.ps1` — one-shot report generator + email sender.
- `tmp/` — generated report bodies.
- `docs/` — setup notes.

## Prerequisites

- Windows 10/11
- PowerShell 5+ (works with Windows PowerShell)
- OpenClaw installed and running
- A Gmail account with **2‑Step Verification** enabled

## Security model (important)

- **Never use your Gmail account password.**
- Create a **Google App Password** and store it in env vars.
- If you accidentally pasted a password anywhere, **rotate it immediately**.

## Setup (end-to-end)

### 1) Create a Gmail App Password

1. Go to: <https://myaccount.google.com/security>
2. Enable **2‑Step Verification**.
3. Go to **App passwords**: <https://myaccount.google.com/apppasswords>
4. Create an app password for **Mail** (e.g. name it `OpenClaw daily report`).

Google shows app passwords with spaces (e.g. `abcd efgh ijkl mnop`). For SMTP you should use it **without spaces**.

### 2) Store credentials as environment variables

Open PowerShell and run:

```powershell
setx OPENCLAW_GMAIL_USER "yellowredcopy@gmail.com"
setx OPENCLAW_GMAIL_APP_PASSWORD "YOUR_16_CHAR_APP_PASSWORD_WITHOUT_SPACES"
```

Notes:
- `setx` writes to the Windows user environment store. It does **not** update the current shell.
- Close and reopen PowerShell after running `setx` if you want to `echo $env:...`.

Verify:

```powershell
echo $env:OPENCLAW_GMAIL_USER
echo $env:OPENCLAW_GMAIL_APP_PASSWORD
```

### 3) Test run (sends an email)

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\run_test_report.ps1
```

This should send an email to the configured recipient (default in the script is `hein.texas@gmail.com`).

### 4) Schedule with OpenClaw Cron

Create a daily 11 AM job in OpenClaw Cron that runs the test script (or a future `run_daily_report.ps1`).

Example concept:
- Schedule: `0 11 * * *` in `America/Chicago`
- Payload: run PowerShell script

OpenClaw Cron runs jobs even when you’re not actively chatting, as long as the Gateway is running.

## Data sources

### Weather (no API key)
- **Open‑Meteo** (JSON): <https://open-meteo.com/en/docs>
- Optional: **wttr.in** (text): <https://wttr.in/>

### Traffic
Traffic is the hardest part to do *fully automatically* without paid APIs:
- TxDOT **DriveTexas**: <https://drivetexas.org/>
- Google Maps traffic layer (visual):
  - Austin: <https://www.google.com/maps/@30.2672,-97.7431,11z/data=!5m1!1e1>

If you want deeper automated traffic summaries, see `docs/traffic.md`.

## How it works (insight)

1. A scheduled job runs a PowerShell script.
2. The script calls Open‑Meteo for two sets of coordinates:
   - Austin (approx): 30.2672, -97.7431
   - 78617/Del Valle (approx): 30.2163, -97.6430
3. It formats a clear report (current + today + tomorrow).
4. It sends email using Gmail SMTP (`smtp.gmail.com:587`) with the app password.

## Customization

- Change the recipient: edit `scripts/run_test_report.ps1`.
- Add more ZIPs/cities: add more Open‑Meteo queries.
- Change the time: update the cron schedule.

## Troubleshooting

- **Email not sending / env vars missing**:
  - If OpenClaw Cron can’t see env vars, this project’s `send_gmail.ps1` includes a fallback to read from the Windows **User** environment store.
- **Gmail blocks sign-in**:
  - Ensure you’re using an **App Password** (not your main password).
  - Ensure 2‑Step Verification is enabled.

---

MIT License (you can change this if needed).
