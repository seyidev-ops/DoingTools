need docker curl openssl
if [ ! -f compose.yml ]; then
  curl -fsSL -o compose.yml https://raw.githubusercontent.com/AienTech/dossier/main/compose.production.yml
  say "Downloaded Dossier's official compose file."
fi
set_env() { # replace KEY=... in .env, or append it
  touch .env; chmod 600 .env
  if grep -q "^$1=" .env; then sed -i.bak "s|^$1=.*|$1=$2|" .env && rm -f .env.bak
  else echo "$1=$2" >> .env; fi
}
grep -q '^POSTGRES_PASSWORD=' .env 2>/dev/null || set_env POSTGRES_PASSWORD "$(openssl rand -hex 24)"
grep -q '^DOSSIER_SECRET=' .env 2>/dev/null   || set_env DOSSIER_SECRET "$(openssl rand -base64 32)"
grep -q '^DOSSIER_PORT=' .env 2>/dev/null     || set_env DOSSIER_PORT 3040
grep -q '^DOSSIER_JOBS_SOURCE=' .env 2>/dev/null || set_env DOSSIER_JOBS_SOURCE freehire
if ! grep -q '^DOSSIER_PASSWORD=argon2id:' .env 2>/dev/null; then
  [ -t 0 ] || die "Run this in a terminal the first time: Dossier needs you to choose a password."
  read -rsp "Choose a password for Dossier: " pw; echo
  read -rsp "Type it again: " pw2; echo
  [ -n "$pw" ] && [ "$pw" = "$pw2" ] || die "The passwords were empty or didn't match. Run it again."
  hash=$(printf '%s\n' "$pw" | docker run --rm -i ghcr.io/aientech/dossier hash-password) \
    || die "Couldn't make the password hash."
  unset pw pw2
  set_env DOSSIER_PASSWORD "$hash"
  say "Password saved (only its hash, in state/dossier/.env)."
fi
docker compose up -d
port=$(grep '^DOSSIER_PORT=' .env | cut -d= -f2)
say "Dossier is starting (the first start downloads about 1.7 GB): http://localhost:${port:-3040}"
say "Sign in with your password, then choose an AI model in Settings > AI provider."
