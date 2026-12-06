#!/bin/bash
# Double-click to open the Haul Stars look lab.
# Starts a local server (if one isn't already running) and opens the lab.
cd "$(dirname "$0")"
URL="http://127.0.0.1:8765/story.html?lab"
if lsof -iTCP:8765 -sTCP:LISTEN >/dev/null 2>&1; then
  echo "Server already running. Opening the lab..."
  open "$URL"
  exit 0
fi
echo "Starting the Haul Stars server. Close this window to stop it."
( sleep 1; open "$URL" ) &
exec python3 -m http.server 8765 --bind 127.0.0.1
