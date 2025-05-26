FROM denoland/deno:1.43.5

RUN apt-get update && apt-get install -y sqlite3 --no-install-recommends && rm -rf /var/lib/apt/lists/*
WORKDIR /app

COPY deno.json ./
COPY src ./src

CMD ["deno", "task", "help"]