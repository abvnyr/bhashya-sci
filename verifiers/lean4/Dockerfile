# Isolated Lean 4 verification sandbox for Living Bhāṣya Engine (Engine A1)
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV ELAN_HOME=/opt/elan
ENV PATH="/opt/elan/bin:${PATH}"

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl git zstd \
    && rm -rf /var/lib/apt/lists/*

RUN curl -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \
    | sh -s -- -y --default-toolchain leanprover/lean4:v4.14.0

WORKDIR /workspace
COPY project/ /workspace/

RUN lake build

ENTRYPOINT ["lean"]
