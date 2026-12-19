# Deployment

1. Transfer the extracted cloud package into this private repository, including the required `papers/` folder only if authorized to upload the material. Never upload `.env` or real credentials.
2. For local use, run `start.bat` on Windows or `python3 server.py` on macOS/Linux.
3. For browser access, connect the private repository to a Docker web service at https://dashboard.render.com/ or an equivalent HTTPS host. Check hosting costs before deploying.
4. Configure server-side variables: `IELTS_PASSWORD` (unique, at least 20 characters), `IELTS_USERNAME` (optional, defaults to candidate), and optionally `OPENAI_API_KEY` (new key). The Dockerfile sets `IELTS_CLOUD=1`. Render supplies `PORT` and `RENDER_EXTERNAL_URL`; other hosts require `IELTS_PUBLIC_ORIGIN` set to the exact HTTPS origin and `PORT`. Set the health check to `/healthz`.
5. Verify the HTTPS site requires authentication for application assets, papers and API endpoints. Test microphone, timers, scoring and transcription. Set the verified service URL in GitHub's About > Website.
6. Keep the service private, export the browser-local register regularly and monitor hosting/API costs.

No live website exists yet. GitHub Pages alone cannot host the Python backend.
