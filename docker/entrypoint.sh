#!/bin/bash
# Starts a virtual screen, a VNC server, a web (noVNC) front end, and the game.
APP_DIR="${APP_DIR:-/app}"
DISKS="${DISKS:-4}"
export DISPLAY="${DISPLAY:-:1}"
W=1000
H=730

pids=()
cleanup() { kill $game "${pids[@]}" 2>/dev/null; exit 0; }
trap cleanup TERM INT

Xvfb "$DISPLAY" -screen 0 ${W}x${H}x24 -nolisten tcp &
pids+=($!)
for _ in $(seq 1 50); do                      # wait for the X socket
    [ -e "/tmp/.X11-unix/X${DISPLAY#:}" ] && break
    sleep 0.1
done

x11vnc -display "$DISPLAY" -forever -shared -nopw -noxdamage -quiet -rfbport 5900 &
pids+=($!)

websockify --web /usr/share/novnc 6080 localhost:5900 >/dev/null 2>&1 &
pids+=($!)

echo "=================================================="
echo " Reve's Puzzle is running."
echo " Open in your browser:  http://localhost:6080"
echo " (click inside the game once so the keyboard works)"
echo "=================================================="

# Esc quits the game; restart it so the browser tab stays usable. Stop everything with stop.bat / Ctrl+C.
while true; do
    python "$APP_DIR/gui.py" "$DISKS" &
    game=$!
    wait $game
    echo "Game closed - restarting..."
    sleep 1
done
