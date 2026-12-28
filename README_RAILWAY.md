# MASTER CRAFTLAND — Railway deployment

## Deploy
1. Upload this project to a **private** GitHub repository (recommended), or deploy the ZIP through your supported Railway workflow.
2. In Railway, create a project and deploy the repository.
3. Railway reads `railway.toml` and `Procfile`; the start script binds to `0.0.0.0:$PORT`.
4. In **Service → Variables**, set:
   - `CRAFTLAND_OWNER_KEY` = `CRAFT-MASTER-436` (or preferably a new long private key)
   - `PYTHONUNBUFFERED` = `1`
5. Generate a Railway public domain and open it. Railway health checks use `/healthz`.

## Important security and persistence notes
- Do not commit `accounts.json`, `proxies.txt`, `banned_uids.json`, or any account credentials to a public repository.
- The bundled default owner key is used only for local/Termux runs. On Railway, login is disabled unless `CRAFTLAND_OWNER_KEY` is explicitly configured.
- Railway's container filesystem is ephemeral unless a Volume is attached. Runtime account changes and generated files may be lost on redeploy/restart. Back up sensitive data securely; never expose it in a public repository.
- Keep this service private to your own use. The dashboard controls an external game automation backend; deploy success does not guarantee third-party game/API availability.
- Free/limited Railway plans may sleep, throttle, or run out of included usage. Background bot tasks are not guaranteed to stay alive on plans that suspend services.

## Local / Termux
```bash
pip install -r requirements.txt
export CRAFTLAND_OWNER_KEY='your-long-private-key'
bash start.sh
```
Open `http://127.0.0.1:8765`.
