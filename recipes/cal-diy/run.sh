need docker openssl
git submodule update --init --recursive >/dev/null 2>&1 || true
if [ ! -f .env ]; then
  cp .env.example .env
  set_env() { # replace KEY=... in .env, or append it
    if grep -q "^$1=" .env; then sed -i.bak "s|^$1=.*|$1=$2|" .env && rm -f .env.bak
    else echo "$1=$2" >> .env; fi
  }
  set_env NEXTAUTH_SECRET "$(openssl rand -base64 32)"
  set_env CALENDSO_ENCRYPTION_KEY "$(openssl rand -base64 24)"
  if command -v npx >/dev/null 2>&1; then
    vapid=$(npx -y web-push generate-vapid-keys --json 2>/dev/null || true)
    if [ -n "$vapid" ]; then
      set_env NEXT_PUBLIC_VAPID_PUBLIC_KEY "$(echo "$vapid" | sed 's/.*"publicKey":"\([^"]*\)".*/\1/')"
      set_env VAPID_PRIVATE_KEY "$(echo "$vapid" | sed 's/.*"privateKey":"\([^"]*\)".*/\1/')"
    fi
  fi
  say "Created tools/cal-diy/.env with fresh secrets."
fi
docker compose up -d
say "Cal.diy: http://localhost:3000"
