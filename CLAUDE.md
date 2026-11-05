# Automatic Job Apply Tool: context for Claude

Owner: Shoyeb Chaudhari (GitHub `ShoyebChaudhari45`). Repo: https://github.com/ShoyebChaudhari45/automatic-job-apply-tool
Uses it on **two Windows laptops**. Each laptop runs its own copy of the app; nothing is shared between them except this repo.

## What this repo is

A monorepo combining two upstream projects (cloned 2026-11-05, nested `.git` removed, history not kept):

| Folder | Source | What it is |
|---|---|---|
| `JobPilot/` | [Rugvedrc/JobPilot](https://github.com/Rugvedrc/JobPilot) (MIT) | **FresherPilot**, the real app. FastAPI + vanilla JS, runs locally at http://localhost:8000. Fetches jobs (LinkedIn, Indeed, Internshala, Wellfound, career pages; Naukri via Apify), AI-filters them (Groq), ranks against the resume (local bge-small embeddings), browser extension autofill / auto-apply, recruiter outreach. **Code-level guide: `JobPilot/CLAUDE.md`** (read it before changing app code). |
| `fresherpilot-reader/` | [Rugvedrc/fresherpilot-reader](https://github.com/Rugvedrc/fresherpilot-reader) (no license) | GitHub Actions script that reads LinkedIn/Indeed while the laptop is off and posts jobs to a "FresherPilot Cloud" server (`/api/reader`, `/api/ingest`, `/api/titles`). **That cloud server is not in either repo, so the reader does nothing for us.** Its workflow lives at `.github/workflows/read.yml` (moved to root, `working-directory: fresherpilot-reader`) and is **manual-only** (schedule commented out) so it doesn't fail every 30 min without `FP_CLOUD_URL` / `FP_CLOUD_SECRET` secrets. |

Root files added by us:
- `README.md`: overview + run steps.
- `setup_windows.bat`: one-time install on a new PC (venv, CPU torch, requirements, import check).
- `start.bat`: start with a console window and open the browser.
- `run_background.bat`: start with no window, output appended to `server.log` (root, git-ignored).
- `FresherPilot.vbs`: runs `run_background.bat` hidden (double-click to start now; path-independent).
- `install_autostart.bat`: writes a `FresherPilot.vbs` with this folder's absolute path into the Windows Startup folder (`%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup`) and starts the app.

## Setting up a laptop (Windows)

1. Install **Python 3.12** (python.org, tick "Add to PATH"), **Git**, and Chrome or Edge.
2. `git clone https://github.com/ShoyebChaudhari45/automatic-job-apply-tool.git` (any folder; laptop 1 uses `D:\projects\auto job apply`).
3. Double-click **`setup_windows.bat`** (downloads torch etc., several minutes).
4. Double-click **`install_autostart.bat`** (starts now + at every Windows sign-in). Or use `start.bat` manually. Never run both: same port 8000.
5. Open http://localhost:8000:
   - **Fresh account**: sign up (first account = owner; on laptop 1 the username is `shoyeb`). Then the onboarding page: Groq key + resume.
   - **Or copy laptop 1's data**: stop the app on both, copy the whole `JobPilot\users\` folder across (it holds `users.json`, `sessions.json`, `server.key` and each account's folder). Same username/password, keys, jobs and applications. After that the two copies diverge; nothing syncs.
6. **Settings → Job search**: the defaults are the upstream author's (AI/ML, GenAI, Python…). Replace them with Shoyeb's target roles and cities.
7. Browser extension: `chrome://extensions` / `edge://extensions` → Developer mode → **Load unpacked** → `<repo folder>\JobPilot\extension` (laptop 1: `D:\projects\auto job apply\JobPilot\extension`). Refresh the app page afterwards. Sign in to LinkedIn / Naukri / Indeed in that browser.

Keys needed: **Groq** (required, free: https://console.groq.com/keys). Optional: Apify (Naukri), NVIDIA (AI fallback), Serper, Gmail app password.

## Windows Smart App Control (important)

Laptop 1 has Smart App Control on. It blocks native DLLs in brand-new wheels ("An Application Control policy has blocked this file"). Fixed by pins in `JobPilot/requirements.txt`:
- `apify-client>=1.8.0,<2` (2.x needs the `impit` DLL)
- `pandas>=2.2,<3`
- `torch==2.6.0` from `https://download.pytorch.org/whl/cpu`, installed **before** the requirements (done by `setup_windows.bat`).
If another package hits that error, try an older stable version first.

## Data, database, hosting

- **No database.** Per-user JSON files under `JobPilot/users/<id>/` (profile, prefs, encrypted keys `keys.enc`, jobs cache, applications, outreach log). `users/` is git-ignored: never commit it, and it is **not backed up by GitHub**; back it up by copying the folder.
- API keys are encrypted with the account password. Lost password: `python -m scripts.reset_password` (from `JobPilot/`, with the venv) — saved keys must then be re-entered.
- **Not hosted anywhere.** Runs only on the laptop while the server process runs. `FP_MODE=local` (default): requests from 127.0.0.1 are signed in as the owner automatically after the first sign-in. Optional remote access via Cloudflare Tunnel: `JobPilot/docs/DEPLOY.md` (not set up).

## How auto-apply works (for explaining to the owner)

Runs in the owner's own browser via the extension, using existing logins. The app builds a queue (AI-approved, not yet applied, best match first; "Auto-apply all" = 25 per run by default, max 50; jobs with special apply instructions skipped in bulk). Per step the extension labels clickable elements, sends a snapshot, the app asks Groq for one action: fill / click / done / skip / needs_user. Hard-coded never-click list (sign in/up, follow, save, share, message…). Pauses for sign-in, CAPTCHA, OTP or unknown questions (Continue / Skip / Stop in the app). Pacing: ~1-2 s per step, 20-40 s between jobs, max 28 steps per job. Only starts when the owner clicks it; nothing applies while the PC is off. Safer option: Alt+Shift+F = fill only, user submits. LinkedIn/Naukri/Indeed ToS forbid automation: recommend low volume.

## UI refresh (2026-11-05)

Done only in CSS + one small script, no app JS/HTML structure changed:
- `JobPilot/web/styles.css`: new tokens at the top (indigo/violet accent `#4f46e5`/`#7c3aed`, Inter font via Google Fonts `@import`, dark palette under both `prefers-color-scheme` and `:root[data-theme="dark"]`), plus a "UI refresh (2026-11)" override layer at the end (frosted topbar, gradient logo/primary buttons, stat tiles, card hover/selected states, focus rings, hero KPI with a fixed gradient for contrast, mobile tweaks).
- `JobPilot/web/theme.js` (loaded in every page's `<head>` right after `styles.css`): applies saved theme from `localStorage` key `fp-theme`, adds the sun/moon toggle (`#themeBtn` in `index.html` topbar; a floating `.theme-float` button on other pages).
- Logo text changed `JF` → `FP` on all pages.
- Screenshot check: headless Edge works because local mode auto-signs in:
  `msedge --headless=new --window-size=1440,900 --virtual-time-budget=8000 --user-data-dir=<tmp> --screenshot=<out.png> http://localhost:8000/static/index.html`
  (phone widths below ~500 px get clipped by headless Edge itself; not a real bug.)

## Rules for Claude in this repo

- Commit/push only when asked. Never commit `JobPilot/users/`, `.env`, keys, `server.log`, `.venv`. Never write passwords or API keys into tracked files (the repo is on GitHub).
- Paths differ per laptop: never hardcode `D:\projects\auto job apply` in tracked scripts; use `%~dp0` / script-relative paths.
- Port 8000 is the live app (often running hidden via auto-start). Test servers on 8001 (see `JobPilot/CLAUDE.md`). To restart the live one: stop the process listening on 8000, then run `FresherPilot.vbs`.
- Python: always `JobPilot\.venv\Scripts\python.exe`; set `PYTHONIOENCODING=utf-8`.
- App code conventions, data-file rules and module map: `JobPilot/CLAUDE.md`.

## History

- 2026-11-05: cloned both upstream repos; installed deps (fixed Smart App Control blocks with pins); started the app; combined into this monorepo and pushed to `main`; created owner account `shoyeb` on laptop 1; UI refresh + dark/light toggle; added background start + Windows auto-start on laptop 1 (verified: app answers on :8000 when launched via the VBS); added `setup_windows.bat`, `install_autostart.bat` and this file for setting up laptop 2.
