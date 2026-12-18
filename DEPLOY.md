# Deploying the Interview Success Hub

Pick one. Option A is the easiest and gives you the full app.

| | A. Streamlit Community Cloud | B. Docker (Render, Railway, Fly...) | C. Vercel (lite) |
|---|---|---|---|
| Features | Everything | Everything | JD analysis, resume match, tailor, audit with claims register, questions, mock scoring, cover letter, pitch, prep plan, delivery coach, thank-you |
| Data | Per-session, temporary. Use Backup in the sidebar | Per-session, temporary | Stays in the visitor's browser. Server stores nothing |
| Password | Yes (`APP_PASSWORD`) | Yes (`APP_PASSWORD`) | Use Vercel Deployment Protection |
| Cost | Free | Free tiers exist | Free tier |

## Before you push anything (privacy checklist)
1. Run `git status` and confirm you do **not** see `.env`, `data/`, `my_private_stories.json` or `secrets.toml`. They are git-ignored; keep it that way.
2. Prefer a **private** GitHub repository.
3. Never paste confidential employer information into any hosted copy.
4. Your real story drafts live in `my_private_stories.json` (local only). The code contains fictional samples only.

Push to GitHub (create an empty repo first):
```
git init
git add .
git status
git commit -m "Interview Success Hub"
git branch -M main
git remote add origin https://github.com/<you>/<repo>.git
git push -u origin main
```

## A. Streamlit Community Cloud (full app, free)
1. Go to share.streamlit.io and sign in with GitHub.
2. Click **Create app**, choose your repository, branch `main`, main file `app.py`.
3. Open **Advanced settings**, choose **Python 3.12**, and paste into **Secrets**:
   ```
   INTERVIEW_HUB_HOSTED = "1"
   APP_PASSWORD = "choose-a-long-password"
   ```
   (Optional: `GEMINI_API_KEY = "..."`. Without it the app runs in Demo mode.)
4. Click **Deploy**. In 2 to 5 minutes you get a `https://<name>.streamlit.app` link.
5. Open it, enter the password, and use **Backup** in the sidebar before you leave. Free apps sleep when idle and forget session data.

## B. Docker (Render, Railway, Fly, any server)
Local test:
```
docker build -t interview-hub .
docker run -p 8501:8501 -e APP_PASSWORD=choose-a-long-password interview-hub
```
Render: **New > Web Service > Build and deploy from a Git repo**, Runtime **Docker**, add the env var `APP_PASSWORD`. The Dockerfile already reads `$PORT`.

## C. Vercel (lite, stateless)
1. In Vercel: **Add New > Project**, import your GitHub repo.
2. Set **Root Directory** to `vercel_app`. Framework Preset: **Other**. No environment variables are needed.
3. Click **Deploy** (about 1 to 2 minutes).
4. Open the link, click **Load sample (fictional)**, and try the buttons. `/api/health` should return `{"ok": true}`.
5. Optional: Project Settings > **Deployment Protection** to require a Vercel login.

CLI alternative:
```
cd vercel_app
npx vercel login
npx vercel --prod
```
If you change anything in `src/`, run `python scripts/build_vercel_bundle.py` to refresh `vercel_app/` before you push.

## Verify after deploying
Paste a job description and your resume, run **Tailor**, then **Audit**, tick the claims, and confirm the VERIFIED download unlocks only when the status says READY.

## Troubleshooting
| Problem | Fix |
|---|---|
| Streamlit Cloud build fails | Check Python 3.12 in Advanced settings and that `requirements.txt` is at the repo root |
| Password box never accepts | Secrets must be valid TOML: `APP_PASSWORD = "text"` with straight quotes |
| My data vanished | Hosted sessions are temporary by design. Use Download backup, then Restore backup |
| Vercel 404 or 500 | Root Directory must be `vercel_app`. Check the function logs for import errors |
| Vercel page loads but buttons fail | Open `/api/health`; if it fails, redeploy after running the bundle script |
