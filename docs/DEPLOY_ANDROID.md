# Run VideoAgents from an Android phone

This deployment runs the Python backend and web UI on a cloud container. The phone only needs Chrome; video/image/audio generation still uses the configured model providers or an external GPU service.

## Deploy as a private Hugging Face Docker Space

1. Sign in to Hugging Face in Chrome and create a **new Space**.
2. Choose **Docker** as the Space SDK and set the Space visibility to **Private**. Do not make this app public: the current VideoAgents web server is designed for local use and does not provide a full public-user authentication layer.
3. Import this GitHub repository and select branch `deploy/android-cloud` (or upload the branch contents). The root `Dockerfile` and README Space metadata configure port 7860.
4. Choose the free CPU Basic hardware to test the interface. Wait for the Space build to finish, then open its App page in Chrome.
5. In VideoAgents, configure an agent engine and the generation-provider credentials you actually have access to.

## Important limits

- The free CPU container is for orchestration and the web interface, not local video diffusion. Actual generation requires provider API access/credits or a separate GPU/ComfyUI service.
- Free Spaces can sleep and their local disk is not durable. Use persistent storage for projects and generated media before relying on it for production; persistent storage may cost money.
- The app stores project data under `/data` in this container. The Docker setup disables the optional LAN drawing and code-preview sidecar ports because a Space exposes only the configured app port.
- This is a first deployment template, not a claim that a live server has already been created. You must create the private Space under your own account.
- Do not paste provider API keys into public files or commit them to GitHub. Enter them in the app's settings only after opening the private Space.
