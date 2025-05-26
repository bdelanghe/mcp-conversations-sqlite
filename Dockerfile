FROM denoland/deno:alpine-1.43.5

RUN apk add --no-cache sqlite
WORKDIR /app

COPY deno.json ./
COPY src ./src

CMD ["deno", "task", "help"]