# Contributing to Agentic OS

Thanks for wanting to build the AI company with us. Every PR makes the empire stronger.

## Setup

```bash
git clone https://github.com/9599salman-crypto/agentic-os.git
cd agentic-os
make install          # pip install -e ".[dev]"
pytest                # offline test suite - no API keys needed
ruff check agentic_os tests
```

## Project layout

```
agentic_os/
├── providers/    # AI providers + fallback registry (pure httpx, no vendor SDKs)
├── core/         # tools, agent loop, orchestrator, workspace memory
├── agents/       # role definitions (the 14 employees + Ava)
├── api/          # FastAPI server + built-in mini dashboard
└── cli.py        # Typer CLI
```

## Good first contributions

### Add a provider
1. If the new API speaks the OpenAI `/chat/completions` protocol, subclass
   `OpenAICompatibleProvider` in `agentic_os/providers/openai_compatible.py` - 10 lines.
2. Otherwise subclass `BaseProvider` (see `anthropic.py` / `gemini.py`).
3. Register it in `FACTORY` in `agentic_os/providers/registry.py`.
4. Add tests in `tests/test_providers.py` using `FakeProvider` (no network).

Rules: no vendor SDKs (only `httpx`), never log API keys, failures must raise `ProviderError`
so the fallback chain can move on.

### Add a tool
1. Subclass `Tool` in `agentic_os/core/tools.py` (`name`, `description`, `run(args)`).
2. Register it in `ToolRegistry.__init__`.
3. Tools that touch the filesystem MUST stay inside the workspace sandbox (`_safe_path`).
4. Add offline tests in `tests/test_tools.py`.

### Add an agent
Just edit `company.yaml` - the orchestrator, CLI, API and dashboard all adapt automatically.
If the role should have a special prompt style, add it to `ROLE_STYLE` in
`agentic_os/agents/roles.py`.

## Before you open a PR

- `pytest` passes (tests must not hit the network - use `FakeProvider`)
- `ruff check agentic_os tests` is clean
- New behavior is documented in the README (and `CHANGELOG.md` for user-visible changes)

## Code style

- Line length 110, `ruff` is the law
- Type hints everywhere in `agentic_os/`
- Comments explain *why*, not *what*

## License

By contributing you agree that your contributions are licensed under the MIT License.
