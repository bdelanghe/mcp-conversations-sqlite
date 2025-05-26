FROM denoland/deno:1.43.5

WORKDIR /app

COPY deno.json ./
COPY src ./src

CMD ["deno", "task", "help"]