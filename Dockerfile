# SGLang RTX Spark / SM12.1 Qwen4 demo — IMAGE RECIPE ONLY
# Builds: pinned upstream base + patches/series + pip lock.
# Does NOT download or bake model weights.
#
# Target: linux/aarch64 with NVIDIA Container Toolkit (Blackwell SM 12.1).
# Build:  docker build -t sglang-spark-qwen4-demo .
#
# License of this packaging: AGPL-3.0-only (see LICENSE + NOTICE). Upstream/project licenses still apply.

FROM nvidia/cuda:13.0.1-devel-ubuntu24.04

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    SGLANG_BASE_COMMIT=a790f5cd1cd386e7e5297197d3b1366f32b56762 \
    SGLANG_REPO=https://github.com/sgl-project/sglang.git

RUN apt-get update && apt-get install -y --no-install-recommends \
      python3.12 \
      python3.12-venv \
      python3-dev \
      git \
      curl \
      ca-certificates \
      build-essential \
      pkg-config \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/demo

# Public carve-out inputs (patches + lock + helper)
COPY patches/ /opt/demo/patches/
COPY manifest/sglang-env.lock.txt /opt/demo/manifest/sglang-env.lock.txt
COPY scripts/apply-patches.sh /opt/demo/scripts/apply-patches.sh
RUN chmod +x /opt/demo/scripts/apply-patches.sh

# Clone pinned base (prefer exact commit; fall back to PR ref if needed)
RUN git clone --filter=blob:none "$SGLANG_REPO" /opt/sglang \
    && cd /opt/sglang \
    && (git fetch --depth 1 origin "$SGLANG_BASE_COMMIT" \
        && git checkout --detach "$SGLANG_BASE_COMMIT") \
       || (git fetch origin pull/55182/head:pr-55182 \
           && git checkout --detach "$SGLANG_BASE_COMMIT")

# Venv + locked deps (no models). Drop the lock's editable sglang VCS line —
# we install from the local clone so patches can be applied after versioning.
RUN python3.12 -m venv /opt/venv \
    && /opt/venv/bin/pip install -U "pip==26.3" setuptools wheel \
    && grep -vE '^-e .*sglang' /opt/demo/manifest/sglang-env.lock.txt \
         > /tmp/requirements.no-sglang.txt \
    && /opt/venv/bin/pip install -r /tmp/requirements.no-sglang.txt \
    && rm -f /tmp/requirements.no-sglang.txt

# Editable install from CLEAN base so vcs-versioning keeps ga790f5cd1, then apply patches
ENV SGLANG_BUILD_RUST_EXTS=none
# --no-deps: the pinned SGLang names orjson, which the lock replaces with meteorjson
RUN /opt/venv/bin/pip install --no-deps -e /opt/sglang/python \
    && /opt/demo/scripts/apply-patches.sh /opt/sglang

ENV PATH=/opt/venv/bin:$PATH \
    PYTHONPATH=/opt/sglang/python \
    VIRTUAL_ENV=/opt/venv \
    HF_HUB_DISABLE_TELEMETRY=1

COPY profiles/spark-qwen4.env.example /opt/demo/profiles/spark-qwen4.env.example

# Runtime mounts models at /models — never COPY weights into the image
VOLUME ["/models"]
EXPOSE 30000
WORKDIR /opt/sglang

# Default: help only; docker-compose.yml supplies serve args + model mounts
CMD ["bash", "-lc", "echo 'Mount models at /models and run sglang serve (see README / docker-compose.yml)'; sglang --help | head -n 40"]
