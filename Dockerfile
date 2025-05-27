FROM debian@sha256:<REPLACE_WITH_ACTUAL_DIGEST>

# Install dependencies for Deno and add non-root user
RUN apt-get update && \
    apt-get install -y curl ca-certificates && \
    useradd -m deno && \
    curl -fsSL https://deno.land/install.sh | DENO_INSTALL=/usr/local sh && \
    ln -s /usr/local/bin/deno /usr/bin/deno && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY deno.json ./
COPY src ./src

USER deno

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 CMD ["deno", "--version"]

CMD ["deno", "task", "help"]