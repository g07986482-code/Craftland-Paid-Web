MASTER OFFICIAL — CRAFT PLAY & LIKE SYSTEM
Credit: MasteR

Run on Termux / Linux:
  pip install -r requirements.txt
  export CRAFTLAND_OWNER_KEY='set-your-own-long-private-key'
  bash start.sh

Open: http://127.0.0.1:8765

Performance updates:
- Dashboard status polling is throttled and overlapping polls are prevented.
- Background polling pauses while the browser tab is hidden.
- Mobile / Eco mode disables expensive decorative motion and blur effects.
- Existing backend and protocol files are retained; no game/API success is simulated.

Security note:
Set CRAFTLAND_OWNER_KEY to a long private value before exposing the server to the internet. The bundled default is for local setup only. Do not publish proxies.txt or account credentials in a public repository.
Do not publish proxies.txt or account credentials in a public repository.


Railway deployment:
  - Railway uses railway.toml / Procfile and start.sh.
  - The server binds to 0.0.0.0 and reads Railway's dynamic $PORT.
  - Set CRAFTLAND_OWNER_KEY in Railway Variables (the bundled local default
    is intentionally disabled on Railway).
  - Health check: /healthz
  - See README_RAILWAY.md for complete setup and persistence/security notes.
