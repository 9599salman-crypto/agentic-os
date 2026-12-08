# Changelog

All notable changes to Agentic OS are documented in this file.
Format based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versioning follows [SemVer](https://semver.org/).

## [0.1.0] - 2026-12-08

### Added
- 14 AI agents across 5 departments, fully defined in `company.yaml`
- Provider router with automatic fallback chain: OpenAI, Anthropic, Google Gemini, Groq, OpenRouter, Ollama + any OpenAI-compatible app (DeepSeek, Mistral, LM Studio, vLLM...)
- Agent tool belt: `web_search`, `fetch_url`, sandboxed `read_file` / `write_file` / `list_files`, `run_python` (opt-in), `notes`
- Orchestrator: goal -> CTO plan (JSON steps) -> parallel execution with dependencies -> executive report by Ava, the AI Chief of Staff
- Workspace memory: shared `notes.md`, event log (`events.jsonl`), run records (`runs/*.json`)
- CLI: `init`, `status`, `agents`, `delegate`, `chat`, `standup`, `board`, `serve`
- REST API: `/api/status`, `/api/chat`, `/api/delegate`, `/api/runs/{run_id}`
- Built-in mini dashboard (zero build step) + full React/TypeScript dashboard in `dashboard/`
- Docker image + docker-compose with optional bundled Ollama (`--profile local`)
- GitHub Actions CI (pytest 3.10-3.12 + dashboard build)
- Offline pytest suite (no API keys, no network)
