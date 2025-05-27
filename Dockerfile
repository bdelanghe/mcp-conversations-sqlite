# debian:bookworm-slim (linux/amd64) pinned for provenance
FROM debian@sha256:364d3f277f79b11fafee2f44e8198054486583d3392e2472eb656d5c780156f5

# Install only what's required to install Deno
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    unzip \
    && useradd -m deno \
    && curl -fsSL https://deno.land/install.sh | DENO_INSTALL=/usr/local sh \
    && ln -s /usr/local/bin/deno /usr/bin/deno \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY deno.json ./
COPY src ./src

USER deno

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 CMD deno --version

SHELL ["/bin/sh", "-c"]
ENTRYPOINT ["deno", "task"]
CMD ["help"]