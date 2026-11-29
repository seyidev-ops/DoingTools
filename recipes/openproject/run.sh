need docker
key=$(secret OPENPROJECT_SECRET_KEY_BASE "openssl rand -hex 64")
if docker container inspect openproject >/dev/null 2>&1; then
  docker start openproject >/dev/null
else
  docker run -d -t --name openproject -p 8080:80 \
    -e SECRET_KEY_BASE="$key" \
    -e OPENPROJECT_HOST__NAME=localhost:8080 \
    -e OPENPROJECT_HTTPS=false \
    -v openproject-pgdata:/var/openproject/pgdata \
    -v openproject-assets:/var/openproject/assets \
    openproject/openproject:18
fi
say "OpenProject is starting (first start takes a few minutes): http://localhost:8080"
say "First login: admin / admin"
