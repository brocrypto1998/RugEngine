#!/usr/bin/env bash
cd "$(dirname "$0")" || exit 1
( sleep 1
  xdg-open http://localhost:8080/web/ >/dev/null 2>&1 || open http://localhost:8080/ >/dev/null 2>&1 ) &
python3 -m http.server 8080