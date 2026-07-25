# syntax=docker/dockerfile:1

FROM python:3.11-slim-bookworm AS builder

RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir --upgrade pip \
    && pip wheel --no-cache-dir --wheel-dir /tmp/wheels multiqc

FROM python:3.11-slim-bookworm

COPY --from=builder /tmp/wheels /tmp/wheels
RUN pip install --no-cache-dir /tmp/wheels/* \
    && rm -rf /tmp/wheels

WORKDIR /data
ENTRYPOINT ["multiqc"]
CMD ["--help"]
