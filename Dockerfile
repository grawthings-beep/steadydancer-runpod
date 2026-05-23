# syntax=docker/dockerfile:1.7

ARG BASE_IMAGE=runpod/comfyui:latest
FROM ${BASE_IMAGE}

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_NO_CACHE_DIR=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        aria2 \
        ca-certificates \
        curl \
        ffmpeg \
        git \
        libgl1 \
        libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

COPY custom_nodes.txt /opt/runpod-steadydancer/custom_nodes.txt
COPY compat_nodes/ /opt/runpod-steadydancer/compat_nodes/
COPY config/ /opt/runpod-steadydancer/config/
COPY workflows/ /opt/runpod-steadydancer/workflows/
COPY scripts/ /opt/runpod-steadydancer/scripts/

RUN chmod +x /opt/runpod-steadydancer/scripts/*.sh \
    && /opt/runpod-steadydancer/scripts/install_custom_nodes.sh

EXPOSE 8188

ENTRYPOINT []
CMD ["/opt/runpod-steadydancer/scripts/start.sh"]
