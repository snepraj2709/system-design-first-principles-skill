# System Design First Principles Skill

This repository contains an installable AI agent skill for Codex, Claude Code, and other coding agents that support skill folders.

This skill turns Codex or Claude Code into a production-grade architecture partner that refuses to jump to tools before reasoning from constraints.

It is not a prompt collection. It is a reusable skill package with a main `SKILL.md`, deeper references, templates, examples, and one-command installers.

## Who This Is For

Use this if you are:

- Building a new production application from a product idea or Product Requirements Document.
- Reviewing an existing architecture before it breaks under real users.
- Preparing for system design interviews with production-aware answers.
- Asking Codex or Claude Code to generate application code and wanting architecture discipline first.
- Trying to avoid shallow answers like "add Redis, Kafka, microservices, and Kubernetes" without cause and effect.

## Problem It Solves

Most AI architecture answers jump to popular tools too early. Real systems are governed by constraints:

- Latency and tail latency.
- Throughput and queue depth.
- Data distance across memory, disk, and network.
- Consistency, availability, retries, and idempotency.
- Saturation of Central Processing Unit, memory, disk input/output, database locks, connection pools, and third-party calls.
- Operational reality: logs, metrics, traces, dashboards, alerts, deploys, rollbacks, backups, and cost.

This skill forces every design decision to explain:

```text
Problem → Constraint → Design choice → Tradeoff → Failure mode → Observability signal
```

## Repository Layout

```text
.
├── README.md
├── LICENSE
├── AGENTS.md
├── install.sh
├── install.ps1
├── gist/
│   └── system-design-first-principles.SKILL.md
└── skills/
    └── system-design-first-principles/
        ├── SKILL.md
        ├── references/
        ├── templates/
        └── examples/
```

## Install On Mac Or Linux

Step 1: clone the repository.

```bash
git clone https://github.com/snepraj2709/system-design-first-principles-skill.git
cd system-design-first-principles-skill
```

Step 2: run the installer.

```bash
./install.sh
```

The script copies the skill to:

- `~/.agents/skills/system-design-first-principles`
- `~/.claude/skills/system-design-first-principles`

## Install On Windows PowerShell

Step 1: clone the repository.

```powershell
git clone https://github.com/snepraj2709/system-design-first-principles-skill.git
cd system-design-first-principles-skill
```

Step 2: run the installer.

```powershell
.\install.ps1
```

The script copies the skill to:

- `$HOME\.agents\skills\system-design-first-principles`
- `$HOME\.claude\skills\system-design-first-principles`

## Use With Codex

After installation, open Codex in any project and ask for the skill by name:

```text
Use the system-design-first-principles skill to design this application from the PRD in docs/prd.md.
```

For code generation:

```text
Use the system-design-first-principles skill to inspect this repo, propose the production architecture, then implement the smallest safe version.
```

For architecture review:

```text
Use the system-design-first-principles skill to review this architecture: React frontend, Node.js backend, PostgreSQL database, Redis cache, BullMQ workers.
```

## Use With Claude Code

After installation, open Claude Code in your project and ask:

```text
Use the system-design-first-principles skill to convert this Product Requirements Document into a production app architecture.
```

Or:

```text
Use the system-design-first-principles skill to explain when Kafka is justified over a simple queue.
```

If your Claude Code setup uses a different skill directory, copy:

```text
skills/system-design-first-principles
```

into that directory.

## Use Only The Gist File

If you do not want the full folder, copy this single file:

```text
gist/system-design-first-principles.SKILL.md
```

Install it as a standalone skill file wherever your agent supports custom skills, or paste it into your agent's reusable instruction system.

The gist version is intentionally condensed. The full folder version is better for deeper architecture work because it includes references, templates, and examples.

## Example Prompts

```text
Use the system-design-first-principles skill to design a URL shortener.
```

```text
Use the system-design-first-principles skill to design an AI market intelligence agent that monitors competitors and generates weekly executive briefs.
```

```text
Use the system-design-first-principles skill to review this architecture: Next.js frontend, FastAPI backend, PostgreSQL, Redis, Celery workers, S3 object storage.
```

```text
Use the system-design-first-principles skill to inspect this repository and build a production-ready MVP without overengineering it.
```

```text
Use the system-design-first-principles skill to explain whether this system needs sharding, caching, queues, streams, or microservices.
```

## Expected Output

The skill pushes the agent to produce architecture answers with:

- Product reality before infrastructure.
- Load assumptions and latency targets, including P50, P95, and P99.
- The first constraint likely to dominate.
- A simplest viable architecture, usually a modular monolith first.
- Data model, API shape, idempotency, indexes, and consistency decisions.
- Failure modes, retries, timeouts, exponential backoff, jitter, dead letter handling, and degraded modes.
- Observability using latency, traffic, errors, and saturation.
- Security, deployment, rollback, backups, disaster recovery, and cost controls.
- Scale evolution across MVP, 10x, 100x, and 1000x.
- A final sentence that names the core tradeoff.

## Troubleshooting

### `./install.sh: permission denied`

Run:

```bash
chmod +x install.sh
./install.sh
```

### The skill does not appear in Codex

Check that this directory exists:

```bash
ls ~/.agents/skills/system-design-first-principles
```

Then restart Codex so it reloads installed skills.

### The skill does not appear in Claude Code

Check that this directory exists:

```bash
ls ~/.claude/skills/system-design-first-principles
```

Then restart Claude Code or reload the current session.

### PowerShell blocks the script

Run the script for the current process only:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\install.ps1
```

### I only want to try it once

Open `gist/system-design-first-principles.SKILL.md` and paste it into your agent as reusable instructions.

## Contributing

Contributions should make the skill stricter, clearer, or more production-aware.

Before opening a pull request:

- Preserve first-principles reasoning.
- Do not add generic architecture advice unless it explains cause and effect.
- Keep every decision connected to `Problem → Constraint → Design choice → Tradeoff → Failure mode → Observability signal`.
- Prefer modular monolith first unless the constraints justify a distributed system.
- Keep examples interview-ready and production-aware.
- Avoid tool worship. Kafka, Redis, Kubernetes, GraphQL, microservices, and sharding should appear only when scale or failure constraints justify them.
- Run the test prompts listed in `AGENTS.md`.

## License

MIT. See `LICENSE`.
