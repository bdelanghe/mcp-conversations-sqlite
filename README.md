# Project: chatgpt-conversation-archive

**Goal:**  
Create a structured, type-safe local processing pipeline for exported ChatGPT conversations using Deno, Zod, and SQLite. The system parses `conversations.json`, stores it in a SQLite database, and supports Markdown/JSONL/CSV exports for journaling, auditing, and workflow introspection (e.g. in Obsidian).

**Features:**
- Zod-based schema validation for all data
- SQLite-backed storage using `deno-sqlite`
- CLI scripts for:
  - Loading/exporting from `conversations.json`
  - Writing filtered Markdown surfaces
  - Exporting `.jsonl` traces for LLM evaluation
- Optional: sync with Obsidian vault folder

**Stack:**
- Runtime: Deno
- Schema: Zod
- DB: SQLite (via `deno-sqlite`)
- Optional tooling: DuckDB, Datasette 

## Development Environment

This project uses Docker and Deno for a consistent development environment.

1.  **Ensure Docker is running.**
2.  **Build the Docker image:**
    ```bash
    docker build -t chatgpt-conversation-archive .
    ```
3.  **Run an interactive container:**
    ```bash
    docker run -it --rm --name chatgpt-dev -v "$(pwd):/app" chatgpt-conversation-archive sh
    ```
    This will drop you into a shell inside the container at the `/app` directory, which is your mounted project root.

Inside the container, you can use Deno tasks defined in `deno.json` (e.g., `deno task load`).

## Docker & Devcontainer Improvements

- The Dockerfile now uses a pinned Debian slim base image for security and reproducibility. Replace `<REPLACE_WITH_ACTUAL_DIGEST>` with the real digest from Docker Hub.
- Deno is installed manually for full control over the runtime version.
- The container runs as a non-root user (`deno`) for improved security.
- A basic HEALTHCHECK is included to help orchestrators monitor container health.
- The devcontainer is now configured to build from the Dockerfile, ensuring your development and production environments match.

To update the digest, run:
```sh
docker pull debian:stable-20250520-slim
docker inspect --format='{{index .RepoDigests 0}}' debian:stable-20250520-slim
```
And replace `<REPLACE_WITH_ACTUAL_DIGEST>` in the Dockerfile.

## Next Steps

1.  **Implement `src/load_conversations.ts`:**
    *   Read `conversations.json`.
    *   Validate data against `ConversationsJsonSchema` from `src/schema/conversation.ts`.
    *   Transform and insert data into the SQLite database (`data/chatgpt.db`).
        *   Define table schemas for conversations, messages, authors, etc.
2.  **Implement `src/export_markdown.ts`:**
    *   Query the SQLite database for conversations.
    *   Allow filtering (e.g., by date, by search term).
    *   Format selected conversations into Markdown files.
3.  **(Optional) Implement JSONL export:**
    *   Create a script to export conversation data (or specific message sequences) into `.jsonl` format for LLM fine-tuning or evaluation.
4.  **Testing:**
    *   Add unit and integration tests for parsing, database operations, and export functionalities.

## Future Considerations

- **Local LLM Experimentation:** If the project extends to local LLM fine-tuning or evaluation using the exported data, Docker Model Runner could be a useful tool for managing and running models locally.
- **AI Agent Integration:** Should the processed conversation archive become a resource for an interactive AI agent, the Model Context Protocol (MCP) and Docker's MCP Toolkit might offer a standardized way to expose data and functionalities.
