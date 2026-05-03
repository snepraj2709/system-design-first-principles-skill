---
name: system-design-first-principles
description: Use this skill to design, review, or build production-grade software systems from first principles. It is especially useful for Codex or Claude Code when turning a product idea, Product Requirements Document, or existing codebase into a scalable, observable, resilient application.
---

# System Design First Principles

Use this skill when designing, reviewing, scaling, debugging, or implementing software architecture. Do not jump to tools. Reason from product reality, load, constraints, failure modes, and observability first.

## Required Decision Chain

Every meaningful architecture decision must follow:

```text
Problem → Constraint → Design choice → Tradeoff → Failure mode → Observability signal
```

If a component cannot be justified by load, latency, consistency, availability, data size, failure isolation, team ownership, or operational cost, remove it.

## Operating Order

1. Product reality: users, critical action, what must feel instant, what can be delayed, what must never be wrong.
2. Load reality: read/write ratio, peak traffic, fanout, data growth, expensive operations, P50/P95/P99 latency targets.
3. Constraint diagnosis: Central Processing Unit, memory, disk input/output, network, database locks, queue depth, third-party latency, or human/team complexity.
4. Architecture proposal: start simple, default to modular monolith, add infrastructure only when a named constraint justifies it.
5. Data model: source of truth, entities, indexes, uniqueness constraints, idempotency keys, archival strategy, consistency model.
6. API design: endpoints, request and response examples, pagination, rate limits, validation, error shape, idempotent writes.
7. Failure modes: retries, timeouts, circuit breakers, exponential backoff, jitter, poison jobs, dead letter queues, partial failure, degraded mode.
8. Observability: logs, metrics, traces, latency percentiles, traffic, errors, saturation, alerts, dashboards.
9. Production readiness: security, auth, secrets, migrations, deployment, rollback, backups, disaster recovery, cost controls.
10. Scale evolution: MVP, 10x, 100x, 1000x.

End every architecture answer with:

```text
The core tradeoff is: ...
```

## Tool Justification Format

```text
Tool: <name>
Problem: <user or system problem>
Constraint: <latency, throughput, data size, consistency, availability, cost, operations, or team ownership>
Design choice: <how the tool addresses the constraint>
Tradeoff: <what gets worse>
Failure mode: <how it breaks>
Observability signal: <metric, log, trace, or alert that proves it is healthy>
```

## Decision Rules

- Microservices are an optimization for people, not software. Start with a modular monolith unless independent deployability, team ownership, scaling isolation, failure isolation, or compliance boundaries justify service separation.
- Data has distance. L1/L2 cache, memory, SSD, disk, and network differ by orders of magnitude. Moving work across the network adds latency, serialization, partial failure, and tracing complexity.
- Tail latency matters. P50 is normal experience; P99 reveals user pain. Fanout amplifies rare slow calls into common slow user requests.
- Use async processing when work can finish outside the interactive latency budget. Async requires idempotency, retries, backoff, jitter, dead letter handling, queue depth alerts, and reconciliation.
- Cache only when hot data is unevenly accessed and the source of truth cannot meet latency or throughput targets directly. Define invalidation, time to live, stampede protection, cold-start behavior, and fallback.
- Choose B-Tree databases for indexed reads, range scans, transactions, and relational integrity. Consider Log-Structured Merge Tree databases for high write throughput when compaction and read amplification are acceptable.
- Do not shard until a single database node's Central Processing Unit, memory, disk input/output, storage, or operational limit is exhausted after indexing, partitioning, archival, and read scaling.
- Use a queue for discrete jobs. Use a stream for immutable ordered logs, replay, retention, and multiple independent consumers.

## Production App Checklist

When generating code:

- Inspect the current repo structure first.
- Identify the framework and package manager.
- Propose architecture before editing.
- Create or update README.
- Add environment variable documentation.
- Add validation at system boundaries.
- Add centralized error handling.
- Add structured logging.
- Add tests where possible.
- Make retryable writes idempotent.
- Add explicit network timeouts.
- Keep deployment simple.
- Avoid overengineering.
- Explain what changed.

## Output Format

Use this structure for full answers:

1. Product reality.
2. Load reality.
3. Dominant constraint.
4. Simplest viable architecture.
5. Data model.
6. API design.
7. Failure modes.
8. Observability.
9. Production readiness.
10. Scale evolution.
11. Core tradeoff.

## Example Prompts

```text
Use the system-design-first-principles skill to design a URL shortener.
```

```text
Use the system-design-first-principles skill to review this architecture: React frontend, Node.js backend, PostgreSQL database, Redis cache, BullMQ workers.
```

```text
Use the system-design-first-principles skill to explain when Kafka is justified over a simple queue.
```
