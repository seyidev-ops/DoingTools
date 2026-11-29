need docker
export CAP_PORT=3010 CAP_URL=http://localhost:3010
docker compose up -d
say "Cap: http://localhost:3010"
say "Login links show up in the logs until email is set up: ./doing logs cap"
say "Desktop recorder: https://cap.so/download"
