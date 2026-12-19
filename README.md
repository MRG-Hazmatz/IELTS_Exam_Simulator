# IELTS Examination Hall — Academic

Private, personal-use IELTS Academic computer examination simulator.

**Status:** Repository initialized; the full application package has been prepared but has not yet been transferred to this repository. A live website has not yet been deployed.

## Features
- 20 Cambridge source entries (19 complete written papers and one partial source) from Academic 14–16 and the Official Cambridge Guide.
- 30 recombined written-paper configurations; repeated source material, not new unseen papers.
- Timed Listening, Reading and Writing with autosave, question flags, automatic submission and a browser-local performance register.
- Automatic Listening and Reading scoring for Cambridge 14–16; manual/imported keys for the Guide.
- Ten original Speaking sets with browser voice prompts, microphone recording, optional transcription and AI feedback.
- Optional OpenAI integration, with credentials supplied server-side. No API key belongs in this repository.
- Password-protected Docker cloud edition for private HTTPS hosting.

## Getting started
Transfer the extracted private cloud deployment package into the root of this repository. See [deployment instructions](DEPLOY.md). Once deployed, add the verified HTTPS address to the repository's About > Website field.

For local use, run `start.bat` on Windows with Python 3 installed, then open http://127.0.0.1:8765/.

## Limitations
The Cambridge audio recordings must be supplied separately. The Official Guide Test 6 scan has missing Reading pages. AI feedback is unofficial; pronunciation is not scored from text. Browser end-to-end, microphone and live API tests still require verification.

## Privacy and rights
Keep this repository private. Only upload Cambridge material if you are authorized to do so; do not redistribute it. This independent study tool is not affiliated with Cambridge, IELTS, IDP or the British Council. Store API credentials in local or hosting-provider environment variables, never in Git.
