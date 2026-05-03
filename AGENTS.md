# AGENTS.md

## Purpose

This repository contains a reusable system design first-principles skill for Claude, Codex, and other coding agents.

## Working Rules

When editing this repository:

1. Preserve first-principles reasoning.
2. Never add generic architecture advice without cause-effect explanation.
3. Every design decision must follow:
   `Problem → Constraint → Design choice → Tradeoff → Failure mode → Observability signal`.
4. Prefer a modular monolith first.
5. Justify microservices only through organizational scale, team ownership boundaries, or independent deployability constraints.
6. Track P99 latency, not only average latency.
7. Include idempotency, retries, timeouts, exponential backoff, jitter, circuit breakers, poison job handling, dead letter queues, and saturation checks in production systems.
8. Keep examples interview-ready and production-aware.
9. Avoid tool worship. Kafka, Redis, Kubernetes, GraphQL, microservices, and sharding must only appear when justified by scale, failure, data ownership, or operational constraints.

## File Rules

- Main skill instructions live in:
  `skills/system-design-first-principles/SKILL.md`

- Long references live in:
  `skills/system-design-first-principles/references/`

- Example outputs live in:
  `skills/system-design-first-principles/examples/`

- Templates live in:
  `skills/system-design-first-principles/templates/`

- The portable single-file version lives in:
  `gist/system-design-first-principles.SKILL.md`

## Test Before Commit

After changing the skill, test it with at least these prompts:

```text
Use the system-design-first-principles skill to design a URL shortener.
```

```text
Use the system-design-first-principles skill to review this architecture: React frontend, Node.js backend, PostgreSQL database, Redis cache, BullMQ workers.
```

```text
Use the system-design-first-principles skill to explain when Kafka is justified over a simple queue.
```

The generated answers should preserve first-principles reasoning and include:

- Product reality before tools.
- A named dominant constraint.
- P50, P95, and P99 latency awareness.
- Explicit failure modes.
- Observability signals.
- A final sentence beginning with `The core tradeoff is:`.
