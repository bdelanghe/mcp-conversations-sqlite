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