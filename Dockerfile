FROM denoland/deno:alpine-1.43.5

# Install SQLite CLI, shadow for user management, and sudo
RUN apk add --no-cache sqlite shadow sudo

# Create a non-root user 'vscode' and add to 'sudo' group
# Also create the vscode group if it doesn't exist.
# Grant passwordless sudo privileges to the vscode user.
RUN groupadd -r vscode && \
    useradd -r -s /bin/sh -g vscode vscode && \
    echo "vscode ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

WORKDIR /app

# Copy project files
# This is done before changing ownership to ensure root owns them initially,
# then we change ownership of /app to vscode.
COPY . .

# Create /app/data, set permissions, and change ownership to vscode
# Ensure /app itself is also owned by vscode to allow creation of files/folders within /app by vscode user.
RUN mkdir -p /app/data && \
    chown -R vscode:vscode /app && \
    chmod -R 777 /app/data # Retain broad permissions for data directory as per original setup

# Switch to the non-root user
USER vscode

# Default entrypoint can be overridden
CMD ["deno", "task", "help"] 