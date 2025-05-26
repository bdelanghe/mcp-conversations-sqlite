# Start from official Deno image (non-root already)
FROM denoland/deno:alpine-1.43.5

# Install SQLite CLI for debugging/inspection
RUN apk add --no-cache sqlite

# Set working directory
WORKDIR /app

# Copy project files into container
COPY . .

# Create writable data directory for SQLite DBs, exports, etc
RUN mkdir -p /app/data && chmod -R 777 /app/data

# Entrypoint is a no-op by default (override via `docker run`)
CMD ["deno", "task", "help"] 