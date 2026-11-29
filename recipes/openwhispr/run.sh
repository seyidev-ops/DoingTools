# Builds and starts the desktop app from source. Needs Node.js 24+.
need node npm
[ -d node_modules ] || npm install
npm run dev
