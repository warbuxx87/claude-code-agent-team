# claude-code-agent-team

**One lead session, a bench of subagents, and every task routed to the cheapest model that can do it well.**

![License: MIT](https://img.shields.io/badge/license-MIT-green)
![Claude Code](https://img.shields.io/badge/Claude-Code-d97757)
![Models: Haiku | Sonnet | Opus](https://img.shields.io/badge/models-Haiku%20%7C%20Sonnet%20%7C%20Opus-blue)

A drop-in template for [Claude Code](https://docs.claude.com/en/docs/claude-code): six ready-made subagents plus a delegation playbook for the lead session. Lookups go to Haiku, everyday work to Sonnet, and Opus is reserved for problems that earn it.

## How it works

```mermaid
flowchart TD
    U([You]) --> L["Lead session<br/>(your main chat)"]
    L -->|lookups, search, summaries| S["scout<br/>Haiku"]
    L -->|research, comparisons| R["researcher<br/>Sonnet"]
    L -->|code, scripts, configs| B["builder<br/>Sonnet"]
    L -->|bug and security checks| V["reviewer<br/>Sonnet"]
    L -->|drafts, docs, emails| W["writer<br/>Sonnet"]
    L -.->|only the hard problems| A["architect<br/>Opus"]

    classDef haiku fill:#d1fae5,stroke:#059669,color:#064e3b
    classDef sonnet fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    classDef opus fill:#ede9fe,stroke:#7c3aed,color:#4c1d95
    class S haiku
    class R,B,V,W sonnet
    class A opus
```

## Routing table

| Agent | Model | Use for |
|---|---|---|
| `scout` | Haiku | File and code search, reading a page or log, quick fact checks, summaries. Read-only. |
| `researcher` | Sonnet | Multi-source web research, tool and product comparisons, "which should I use". |
| `builder` | Sonnet | Writing and editing code, scripts, configs. |
| `reviewer` | Sonnet | Checking non-trivial finished work for bugs and security problems. Read-only. |
| `writer` | Sonnet | Drafting emails, docs, posts, notes. Drafts only; never sends. |
| `architect` | Opus | Hard design, big multi-step plans, debugging that others could not crack. |

Optional examples live in [`agents/specialists/`](agents/specialists): `finance` (budgeting via a finance MCP server) and `home-assistant` (smart-home control and config).

## Why

- **Cheap-first routing.** The default is the lowest tier that can do the job; escalation has to be justified. See [docs/routing-philosophy.md](docs/routing-philosophy.md).
- **Parallel fan-out.** Independent pieces go to several agents in a single message instead of one long serial chain.
- **Concise reports.** Agents return the answer, not raw dumps, so the lead's context stays small.
- **Human in the loop.** Anything that sends, posts, buys, deletes, or affects the real world requires your approval first.
- **Don't over-delegate.** Quick things (one file read, a one-line edit) are handled by the lead directly, because spawning an agent has overhead.

## Quick start

```bash
git clone https://github.com/warbuxx87/claude-code-agent-team.git
cd claude-code-agent-team
./install.sh --dry-run          # preview
./install.sh                    # install the core agents
./install.sh --with-specialists # also install the optional specialists
```

The installer copies agents into `~/.claude/agents`, backs up any file it would overwrite to `<file>.bak.<timestamp>`, and installs `templates/CLAUDE.md` as `~/.claude/CLAUDE.md` only if you do not already have one. If you do, it prints how to merge it.

**Manual install:** copy `agents/*.md` to `~/.claude/agents/` and merge `templates/CLAUDE.md` into `~/.claude/CLAUDE.md` (or a project's `CLAUDE.md`). Start a new Claude Code session afterward.

## Customize

**Add an agent.** Create `agents/<name>.md`:

```markdown
---
name: my-agent
description: One line telling the lead when to use this agent.
model: sonnet            # haiku | sonnet | opus | inherit
tools: Read, Grep, Glob  # optional; omit to inherit all tools
---
Instructions for the agent, written in second person. Say what it does,
what it must never do, and what its final report looks like.
```

The `name` must match the filename. Then add a row to the routing table in `templates/CLAUDE.md` so the lead knows when to call it, and run `python3 scripts/validate_agents.py`.

**Use a specialist.** Specialists are agents tied to external tools. `finance` expects a finance MCP server; `home-assistant` expects a Home Assistant MCP server and a config repo. Install them with `--with-specialists`, connect the matching MCP server, and add them to your routing table. Use them as patterns for your own domain agents.

**Tune the tiers.** Change `model:` in any agent's frontmatter. Moving an agent down a tier is the cheapest experiment you can run.

## Repository layout

```
.
├── agents/
│   ├── architect.md
│   ├── builder.md
│   ├── researcher.md
│   ├── reviewer.md
│   ├── scout.md
│   ├── writer.md
│   └── specialists/          # optional examples
│       ├── finance.md
│       └── home-assistant.md
├── templates/CLAUDE.md       # the lead's delegation playbook
├── scripts/validate_agents.py
├── docs/routing-philosophy.md
├── install.sh
├── .github/                  # CI and issue template
├── CONTRIBUTING.md
└── LICENSE
```

## License

[MIT](LICENSE)
