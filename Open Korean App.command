#!/bin/bash
# Opens the Korean app at http://localhost:8732 so embedded YouTube videos play (they fail with Error 153 on file://).
# Keep this Terminal window open while studying; close it (or press Ctrl+C) to stop.
cd "$(dirname "$0")" || exit 1
PORT=8732
URL="http://localhost:$PORT/language-app-project.html"
if ! curl -s -o /dev/null "http://localhost:$PORT/"; then
  python3 -m http.server "$PORT" --bind 127.0.0.1 >/dev/null 2>&1 &
  SERVER=$!
  for i in 1 2 3 4 5 6 7 8 9 10; do curl -s -o /dev/null "http://localhost:$PORT/" && break; sleep 0.3; done
fi
open "$URL"
echo "Korean app running at $URL"
echo "Leave this window open while you study. Press Ctrl+C to stop."
[ -n "$SERVER" ] && wait "$SERVER"
