FROM python:3.7-bullseye

WORKDIR /workspace

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONPATH=/workspace

COPY docker/requirements.txt /tmp/requirements.txt

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      bash \
      git \
      tini && \
    rm -rf /var/lib/apt/lists/*

RUN python -m pip install --no-cache-dir --upgrade "pip==21.3.1" "setuptools==59.6.0" "wheel==0.37.1" && \
    python -m pip install --no-cache-dir -r /tmp/requirements.txt

EXPOSE 8888
