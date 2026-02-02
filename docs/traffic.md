# Traffic notes

## Why traffic is harder than weather
Weather is easy to fetch from free endpoints (e.g., Open‑Meteo). Traffic is usually behind:
- Google Maps APIs (paid / key required)
- Waze APIs (not public)
- Commercial feeds

## What this project does today
To keep it "no API key required", we include:
- DriveTexas (TxDOT) link
- Google Maps traffic layer link

## Options for richer traffic summaries (if you want)
1) **Manual commute routes**
   - You provide origin/destination. The email includes direct Google Maps route links.

2) **Scrape incident feeds (public sites)**
   - Possible but fragile and can break with site changes or rate limiting.

3) **Use a paid API**
   - Google Directions API / Maps Traffic data.
   - Best reliability, but requires a billing account.
