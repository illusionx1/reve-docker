# Reve's Puzzle (4-peg Tower of Hanoi) - Pygame game in a container.
# The game draws on a virtual screen (Xvfb); x11vnc + noVNC stream that screen to your
# web browser, so on any PC you just open http://localhost:6080
FROM python:3.12-slim-bookworm

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    DISPLAY=:1 \
    SDL_VIDEODRIVER=x11 \
    SDL_AUDIODRIVER=dummy

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
        xvfb xauth x11vnc novnc websockify fonts-dejavu-core procps \
 && rm -rf /var/lib/apt/lists/* \
 && printf '<!doctype html><meta charset="utf-8"><meta http-equiv="refresh" content="0; url=vnc.html?autoconnect=true&resize=scale&reconnect=true">' \
        > /usr/share/novnc/index.html

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY *.py ./
COPY docker/ ./docker/
RUN sed -i "s/\r$//" docker/*.sh && chmod +x docker/*.sh

EXPOSE 6080
ENTRYPOINT ["/app/docker/entrypoint.sh"]
