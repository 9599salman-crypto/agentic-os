<div align="center">

# Agentic OS

**You are the CEO. Your entire company is AI.**

One repository. One human. Fourteen AI agents. Six AI providers.
Give a goal - the company plans, works, and reports back.

[![CI](https://github.com/9599salman-crypto/agentic-os/actions/workflows/ci.yml/badge.svg)](https://github.com/9599salman-crypto/agentic-os/actions/workflows/ci.yml)
[![Python](https://img.shields.io/badge/python-3.10%2B-blue)](https://www.python.org/)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen)](CONTRIBUTING.md)

English | [हिन्दी](README.hi.md)

</div>

---

## What is Agentic OS?

Agentic OS is an **Agentic Operating System**: you (the human CEO) state a goal, and a virtual company - staffed entirely by AI agents - breaks it down, executes it department by department, and delivers an executive report.

It is inspired by and builds on the ideas of:

- [1mancompany/OneManCompany](https://github.com/1mancompany/OneManCompany) - the "Agentic Operating System" concept: one human CEO, AI agents as the team
- [nicepkg/auto-company](https://github.com/nicepkg/auto-company) - a fleet of AI agents working together 24/7
- [MaxMiksa/Autonomous-Company](https://github.com/MaxMiksa/Autonomous-Company) - a local virtual company with many AI roles
- [paperclipai/paperclip](https://github.com/paperclipai/paperclip) - AI teammates for real work

## Why Agentic OS?

| Capability | Agentic OS | Typical agent repos |
| --- | --- | --- |
| AI providers | 6 built-in + **any OpenAI-compatible app** (DeepSeek, Mistral, LM Studio, vLLM...) | usually exactly one |
| Reliability | **automatic fallback chain**: a provider down? the next one takes over | no fallback |
| Local & private | **Ollama** support - run the whole company offline | rare |
| Interfaces | CLI + **REST API** + **React dashboard** | CLI only |
| Vendor lock-in | none - pure `httpx`, no provider SDKs | SDK-bound |
| Org model | 14 roles, 5 departments, fully YAML-configurable | fixed scripts |
| Deploy | Docker + docker-compose (optional bundled Ollama) | manual |

## The company

CEO: **you**. Fourteen AI agents across 5 departments:

| # | Agent | Department | Mission |
| --- | --- | --- | --- |
| 1 | Chief Technology Officer | Engineering | Turn goals into pragmatic technical plans |
| 2 | Software Engineer | Engineering | Write production-quality code |
| 3 | DevOps & Release Engineer | Engineering | CI/CD, Docker, release checklists |
| 4 | QA Engineer | Engineering | Test plans, edge cases, bug reports |
| 5 | Product Designer | Product & Design | UX flows, layouts, copy |
| 6 | Chief Marketing Officer | Marketing & Growth | Positioning, messaging, launch plans |
| 7 | Growth Hacker | Marketing & Growth | Low-budget acquisition experiments |
| 8 | Content Writer | Marketing & Growth | Landing copy, blogs, social threads |
| 9 | Chief Financial Officer | Finance & Data | Budgets, pricing, unit economics |
| 10 | Data Analyst | Finance & Data | KPIs, queries, dashboards |
| 11 | Market Researcher | Finance & Data | Competitor scans with sources |
| 12 | Head of People (HR) | Operations | Hiring, onboarding, culture |
| 13 | Legal Advisor | Operations | Compliance checklists (not legal advice) |
| 14 | Customer Support Lead | Operations | Playbooks, macros, escalations |

The whole org chart lives in one file: [`company.yaml`](company.yaml). Rename roles, add agents, build your own startup shape.

## Architecture

```mermaid
flowchart TB
    You["You (Human CEO)"] -->|goal / chat| CLI["CLI: agentic-os"]
    You -->|browser| UI["React Dashboard"]
    CLI --> ORCH["Orchestrator + Chief of Staff"]
    UI -->|REST| API["FastAPI server"]
    API --> ORCH
    ORCH --> PLAN["Planning: goal to subtasks (JSON)"]
    PLAN --> AG["14 AI agents run in parallel"]
    AG --> TOOLS["Tool belt: web_search, fetch_url, files, run_python, notes"]
    AG --> MEM[("Workspace memory: notes, events, runs")]
    ORCH --> ROUTER["Provider router with auto-fallback"]
    ROUTER --> OAI["OpenAI"]
    ROUTER --> ANT["Anthropic"]
    ROUTER --> GEM["Google Gemini"]
    ROUTER --> GRQ["Groq"]
    ROUTER --> ORR["OpenRouter"]
    ROUTER --> OLL["Ollama (local)"]
    ROUTER --> ANY["Any OpenAI-compatible app"]
```

## Quickstart

```bash
git clone https://github.com/9599salman-crypto/agentic-os.git
cd agentic-os
pip install -e .

agentic-os init          # creates .env + company.yaml + workspace/
# edit .env and add at least one API key

agentic-os status        # which providers are ready
agentic-os agents        # meet the team
agentic-os delegate "Design and spec a landing page for my SaaS, then write the copy"
agentic-os chat          # talk to Ava, the AI Chief of Staff
agentic-os serve         # REST API + dashboard at http://localhost:8000
```

Optional full React dashboard (replaces the built-in mini dashboard):

```bash
cd dashboard
npm install
npm run build
cd ..
agentic-os serve         # now serves dashboard/dist
```

No API key? Run fully local:

```bash
ollama pull llama3.1
# nothing else needed - Ollama is auto-detected at http://localhost:11434
```

## Providers

| Provider | Env key | Default model |
| --- | --- | --- |
| OpenAI | `OPENAI_API_KEY` | `gpt-4o-mini` |
| Anthropic | `ANTHROPIC_API_KEY` | `claude-sonnet-4-20250514` |
| Google Gemini | `GEMINI_API_KEY` | `gemini-2.0-flash` |
| Groq | `GROQ_API_KEY` | `llama-3.3-70b-versatile` |
| OpenRouter | `OPENROUTER_API_KEY` | `openai/gpt-4o-mini` |
| Ollama (local) | none needed | `llama3.1` |
| Any OpenAI-compatible app | `CUSTOM_BASE_URL` + `CUSTOM_API_KEY` + `CUSTOM_MODEL` | your pick |

Models are overridable (`OPENAI_MODEL`, `GROQ_MODEL`, ...), and provider order via `AGENTIC_OS_PROVIDERS` or `company.yaml`. The first ready provider handles a request; failures automatically fall through to the next - a down API never blocks the company.

## CLI reference

| Command | What it does |
| --- | --- |
| `agentic-os init` | create `.env`, `company.yaml`, `workspace/` |
| `agentic-os status` | provider + company status |
| `agentic-os agents` | list the 14 agents |
| `agentic-os delegate "GOAL"` | full company run: plan, execute, report |
| `agentic-os chat` | interactive chat with the Chief of Staff |
| `agentic-os standup` | every agent reports its focus today |
| `agentic-os board` | past runs and task status |
| `agentic-os serve` | start API + dashboard |

## REST API

| Endpoint | Method | Purpose |
| --- | --- | --- |
| `/api/status` | GET | company, agents, providers, runs, events |
| `/api/chat` | POST | chat with Ava (Chief of Staff) |
| `/api/delegate` | POST | start a company run for a goal |
| `/api/runs/{run_id}` | GET | run progress, tasks, report |

## Configuration

`company.yaml` is the single source of truth for the org chart and provider order:

```yaml
company:
  name: One-Person Empire
  ceo: Human CEO
  workspace: workspace

providers:
  - openai
  - anthropic
  - gemini
  - groq
  - openrouter
  - ollama

agents:
  - id: cto
    title: Chief Technology Officer
    department: Engineering
    goal: Turn product goals into pragmatic technical plans.
  # ... 14 agents total, see company.yaml
```

See [`examples/custom_company.yaml`](examples/custom_company.yaml) for a lean 5-agent startup.

## Project structure

```
agentic-os/
├── agentic_os/            # Python core
│   ├── providers/         # 6 providers + fallback registry
│   ├── core/              # agent, orchestrator, tools, memory
│   ├── agents/            # 14 role definitions
│   ├── api/               # FastAPI server + mini dashboard
│   └── cli.py             # Typer CLI
├── dashboard/             # React + TypeScript dashboard (Vite)
├── tests/                 # pytest suite (no network needed)
├── examples/              # custom org charts + sample goals
├── company.yaml           # your org chart
└── docker-compose.yml     # optional, with bundled Ollama
```

## Roadmap

- [ ] Vector memory (long-term company knowledge)
- [ ] Agent-to-agent review meetings before reports
- [ ] Slack / Discord connectors
- [ ] Scheduled autonomous runs (true 24/7 mode)
- [ ] Plugin SDK for custom tools

## Contributing

PRs are welcome - see [CONTRIBUTING.md](CONTRIBUTING.md). Good first issues: new providers, new tools, new agents.

## License

[MIT](LICENSE) - free to use, fork and build your empire.

## Disclaimer

AI agents can make mistakes and API usage costs money. Review outputs before shipping anything to production. The Legal and Finance agents provide templates and thinking frameworks - not professional advice.
