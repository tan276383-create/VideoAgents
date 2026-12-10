# Run VideoAgents from an Android phone

This branch adds a GitHub Codespaces development container. The VideoAgents backend runs in GitHub's cloud; Android only opens the forwarded web app in Chrome.

## Start it

1. Open [this Codespaces creation link](https://codespaces.new/tan276383-create/VideoAgents/tree/deploy/android-cloud) in Chrome.
2. If GitHub asks for a branch, select `deploy/android-cloud`.
3. Choose a **2-core** machine. Do not enable paid usage or add a payment method just for this test.
4. Wait for the first build to finish. It installs Python dependencies, FFmpeg and Chromium; this can take several minutes.
5. The dev container starts VideoAgents automatically and forwards port **8630** privately. Open the forwarded **VideoAgents** port in the Ports tab; it opens the app in Chrome.
6. The project data is saved in the Codespace workspace under `data/`. Stop the Codespace when finished; it can be resumed later.

## Limits and cost

- Personal GitHub Free accounts currently include **120 Codespaces core-hours and 15 GB-month storage**. A 2-core Codespace uses 2 core-hours per active hour, so that is up to about 60 active hours if storage quota is not exceeded. Usage beyond the allowance is blocked unless billing is enabled. Check your own GitHub billing page before use.
- Codespaces has CPU only here. It runs the workflow and web interface, not local video diffusion. Image/video/audio generation still requires provider API credentials/credits or a separate GPU/ComfyUI service.
- This is a cloud development workspace, not an always-on production server. GitHub may stop it after inactivity; stop it manually when done to conserve the free allowance.
- The forwarded port is private to your GitHub account. Do not change it to public.
- Never commit provider API keys to GitHub. Enter them only in VideoAgents settings after opening your private forwarded app.

## Other deployment option

A Hugging Face Docker Space can run this Dockerfile, but current Hugging Face documentation says Docker Spaces require a PRO subscription even on CPU Basic. It is therefore not the free-first option.
