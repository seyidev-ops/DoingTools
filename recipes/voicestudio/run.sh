# Runs VoiceStudio's CPU image. For NVIDIA/AMD GPUs see:
# https://github.com/debpalash/VoiceStudio/blob/main/docs/install/docker.md
need docker
key=$(secret OMNIVOICE_API_KEY "openssl rand -hex 32")
if docker container inspect omnivoice >/dev/null 2>&1; then
  docker start omnivoice >/dev/null
else
  docker run -d --name omnivoice \
    -p 127.0.0.1:3900:3900 \
    -e OMNIVOICE_API_KEY="$key" \
    -e OMNIVOICE_DATA_DIR=/app/omnivoice_data \
    -v omnivoice-data:/app/omnivoice_data \
    ghcr.io/debpalash/voicestudio:stable
fi
say "VoiceStudio: http://localhost:3900"
say "API key: $key"
