need docker openssl
pw=$(secret APP_PASSWORD "openssl rand -base64 18 | tr -d '/+='")
sx=$(secret SEARXNG_SECRET "openssl rand -hex 32")
cat > .env <<ENV
APP_PASSWORD=$pw
SEARXNG_SECRET=$sx
SEO_HOST_PORT=3030
ENV
docker compose --profile searxng up -d --build
say "SEO Tool: http://localhost:3030 (first build takes a few minutes)"
say "Password: $pw"
