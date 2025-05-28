FROM denoland/deno:alpine

RUN apk add --no-cache bash

WORKDIR /app

COPY deno.json ./
COPY src ./src

USER deno

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 CMD ["deno", "--version"]

CMD ["deno", "task", "help"]