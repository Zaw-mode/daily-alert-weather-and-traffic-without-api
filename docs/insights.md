# Insights / lessons learned

- **Never use the Gmail account password** for automation. Always use a Google **App Password**.
- `setx` writes env vars for **future processes**. Long-running processes (like the OpenClaw gateway) may not inherit them.
- Workaround used here: the mail sender script reads the env vars from the Windows **User environment store** as a fallback.
- Weather: Open‑Meteo provides stable JSON responses without a key, ideal for automation.
- Traffic: truly automated, detailed traffic usually requires paid APIs. For no-key operation, links are the safest baseline.
