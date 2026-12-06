# Reve's Puzzle - Docker Package

Runs the Pygame game inside a container and shows it **in your web browser**, so it works the same
on Windows, macOS and Linux with nothing to install except Docker.

## 1. One-time setup

Install **Docker Desktop**: https://www.docker.com/products/docker-desktop
(Windows: accept the WSL 2 option when asked, then open Docker Desktop and wait until it says
"Engine running".)

## 2. Run the game

**Windows:** unzip the folder, then double-click `run.bat`.
**macOS / Linux:** open a terminal in the folder and run `bash run.sh`.

The first run downloads and builds the image (about 150 MB, a few minutes). Your browser then
opens **http://localhost:6080** with the game. Click inside the game once so the keyboard works.

Or by hand, in a terminal inside this folder:

    docker compose up --build -d
    (then open http://localhost:6080)

## 3. Stop it

Double-click `stop.bat` (or `bash stop.sh`, or `docker compose down`).

## 4. Options

| What | How |
|---|---|
| Start with more disks | Edit `DISKS: "4"` in `docker-compose.yml` (3 to 8), then run `run.bat` again |
| Use another port | Change `"127.0.0.1:6080:6080"` to e.g. `"127.0.0.1:8080:6080"` and open http://localhost:8080 |
| Quit the game | `Esc` restarts the game (the container keeps running). Use `stop.bat` to stop everything |

The game is only reachable from your own PC (the port is bound to 127.0.0.1).

## 5. Run the tests inside Docker

Double-click `run-tests.bat` (or `bash run-tests.sh`). It runs all four test suites, including a run
of the real game window on a virtual screen. Screenshots appear in the `screenshots` folder.
Takes about 1 minute.

## 6. Game controls

| Action | How |
|---|---|
| Move a disk | Drag the top disk, or click a peg then click the target peg |
| Undo / Reset | `U` or `Ctrl+Z` / `R` |
| Disks 3 to 8 | `Up` / `Down` or the `+` / `-` buttons |
| Hint | `H` |
| Watch Alg 1 / Alg 2 | `1` / `2` |
| Pause, step | `Space`, `Right arrow` |
| Compare screen | `C` (`Esc` closes it) |

## 7. How it works

Xvfb (virtual screen) -> the game draws on it -> x11vnc shares that screen -> noVNC/websockify
shows it in your browser on port 6080. Files: `Dockerfile`, `docker-compose.yml`,
`docker/entrypoint.sh` (starts everything), `docker/run_tests.sh`, and the game's `.py` files.

## 8. Troubleshooting

| Problem | Fix |
|---|---|
| `docker` not found / "Cannot connect to the Docker daemon" | Open Docker Desktop and wait for "Engine running", then run again |
| Browser shows "unable to connect" | Wait 10 to 20 seconds after `run.bat`, then refresh. Check `docker compose logs game` |
| Port 6080 already in use | Change the port as in section 4 |
| Keys do nothing | Click once inside the game picture |
| The game picture is small or blurry | Resize the browser window; the view scales to fit |
| Brief freeze at 8 disks | Normal: the BFS solver builds its table (about 1 second) |
