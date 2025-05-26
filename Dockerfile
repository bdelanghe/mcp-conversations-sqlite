FROM denoland/deno:alpine-1.43.5

# Install SQLite CLI (optional but useful)
RUN apk add --no-cache sqlite

WORKDIR /app

# Copy project files
COPY . .

# Permissions for writing SQLite database
RUN mkdir -p /app/data && chmod -R 777 /app/data

# Default entrypoint can be overridden
CMD ["deno", "task", "help"] 