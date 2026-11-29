# Runs from tools/<tool> (the downloaded source) when "clone" is true,
# otherwise from state/<tool>. Helpers: say, warn, die, need, secret, open_url.
need docker
docker compose up -d
say "Tool Name: http://localhost:8000"
