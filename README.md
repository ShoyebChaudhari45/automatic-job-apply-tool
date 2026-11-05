# Automatic Job Apply Tool

Two projects in one repo:

| Folder | What it is |
|---|---|
| [`JobPilot/`](JobPilot/) | **FresherPilot**: the main app. Fetches jobs from LinkedIn, Naukri, Indeed, Internshala, Wellfound and career pages, filters them with AI, ranks them against your resume, and helps you apply (browser extension autofill / auto-apply) and reach recruiters. Runs on your PC. See [JobPilot/README.md](JobPilot/README.md). |
| [`fresherpilot-reader/`](fresherpilot-reader/) | Optional helper that runs on GitHub Actions ([`.github/workflows/read.yml`](.github/workflows/read.yml)) and reads LinkedIn/Indeed while your PC is off. It sends jobs to a FresherPilot cloud server, which is **not** part of this repo, so it needs `FP_CLOUD_URL` and `FP_CLOUD_SECRET` secrets. The workflow is manual-only until those are set. |

Based on [Rugvedrc/JobPilot](https://github.com/Rugvedrc/JobPilot) and [Rugvedrc/fresherpilot-reader](https://github.com/Rugvedrc/fresherpilot-reader).

## Run the app (Windows)

```bat
cd JobPilot
python -m venv .venv
.venv\Scripts\activate
pip install torch==2.6.0 --index-url https://download.pytorch.org/whl/cpu
pip install -r requirements.txt
set PYTHONIOENCODING=utf-8
python main.py
```

Then open http://localhost:8000, create your account, and add a free [Groq API key](https://console.groq.com/keys) in **Settings** and upload your resume. Or just double-click `start.bat` once the setup above is done.

> The torch line and the `apify-client` / `pandas` version pins are needed on Windows PCs with **Smart App Control** on, which blocks the DLLs in their newest releases.

### Browser extension (autofill / auto-apply)

Open `chrome://extensions` (or `edge://extensions`), turn on **Developer mode**, click **Load unpacked** and select `JobPilot/extension/`.
