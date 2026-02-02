# End-to-end process

This is the end-to-end build story of the project.

1) Boss wanted a daily 11 AM email report with Austin weather and traffic.
2) We chose free/no-key weather sources:
   - Open‑Meteo JSON
   - (Optional) wttr.in text
3) We avoided leaking credentials:
   - Use Gmail **App Password** (requires 2‑Step Verification)
   - Store in environment variables
4) We implemented email sending via Gmail SMTP:
   - `smtp.gmail.com:587` with TLS
5) We scheduled with OpenClaw Cron.
6) We discovered a common Windows issue:
   - env vars written by `setx` aren’t inherited by already-running services
   - fix: script reads from Windows user environment store as fallback

Result: a reproducible setup others can copy.
