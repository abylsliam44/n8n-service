# n8n on Render (Docker)

Production-ready n8n service for Render.com with automatic secure configuration via `render.yaml`.

## Deploy
1. Push this repo to GitHub and create a new Web Service on Render from this repository. Render will auto-detect Docker and `render.yaml`.
2. Choose the Free plan (or higher) and create the service. The URL will be automatically set to: `https://n8n-agent.onrender.com`.

## What to do AFTER deploy
- In the [Render Dashboard](https://dashboard.render.com), open your `n8n-agent` service → Environment.
- Find the `OPENAI_API_KEY` variable and replace the placeholder with your real API key.
- Save changes and trigger a deploy if prompted.

Notes:
- `N8N_BASIC_AUTH_PASSWORD` and `N8N_ENCRYPTION_KEY` are generated automatically by Render because of `generateValue: true`.
- You do NOT need to set `N8N_HOST` or `WEBHOOK_URL` — n8n will detect them automatically on Render.
- Basic Auth is ON. Username: `admin`. Password: the generated value in Environment variables.

## Import a workflow in n8n
1. Open `https://n8n-agent.onrender.com` and log in with Basic Auth.
2. Click the menu (top right) → Import → Import from File (or Import from URL).
3. Select your exported `.json` workflow file or paste a URL, then confirm to import.

## Local structure
- `Dockerfile` — uses `n8nio/n8n:latest`, exposes port 5678.
- `render.yaml` — Render IaC: service definition and secure env vars.
- `.gitignore` — common ignores for Node/macOS/Docker.

