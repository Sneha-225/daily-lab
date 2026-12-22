#!/bin/zsh
# Double-click to see the gallery on this Mac. Close this window to stop it.
cd "${0:A:h}"
( sleep 1; open http://127.0.0.1:8766/ ) &
python3 -m http.server 8766 --bind 127.0.0.1
