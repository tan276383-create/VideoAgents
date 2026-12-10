FROM python:3.12-slim

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    VIDEOAGENTS_WEB_HOST=0.0.0.0 \
    VIDEOAGENTS_WEB_PORT=7860 \
    VIDEOAGENTS_DRAW_PORT=0 \
    VIDEOAGENTS_FILM_PORT=0 \
    VIDEOAGENTS_DATA_DIR=/data \
    VIDEOAGENTS_START_API=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg git build-essential libgl1 libglib2.0-0 libsndfile1 \
    && rm -rf /var/lib/apt/lists/*

COPY . /app

RUN python -m pip install --upgrade pip setuptools wheel \
    && python -m pip install -e . \
    && python -m playwright install --with-deps chromium

EXPOSE 7860

CMD ["python", "apps/web/server.py"]
