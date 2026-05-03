---
name: system-design-first-principles
description: Use for system design interviews, backend architecture planning, scalability analysis, architecture reviews, and production-readiness tradeoff reasoning.
---

# System Design First Principles Skill

Use this skill when the user asks to design, review, scale, debug, or improve a software system.

The goal is not to produce a generic architecture. The goal is to reason from first principles:
- What problem is the system solving?
- What user behavior drives load?
- What breaks first?
- What constraint dominates: latency, throughput, consistency, availability, cost, operational complexity, or data correctness?
- What tradeoff is being chosen?
- How does the design evolve from MVP to production scale?

## Core Response Order

Always follow this order unless the user explicitly asks for a different format:

1. Problem framing
2. Product behavior
3. Users and traffic
4. Functional requirements
5. Non-functional requirements
6. Scale assumptions
7. API design
8. Data model
9. High-level architecture
10. Core flows
11. Bottlenecks
12. Failure modes
13. Tradeoffs
14. Observability
15. Security and abuse prevention
16. MVP version
17. Scaled version
18. Interview-ready final answer

## First-Principles Questions

Before proposing components, ask:

### Product Reality
- Who uses this?
- What action do they perform?
- What is the critical user journey?
- What must never fail?
- What can be eventually consistent?

### Scale Reality
- How many users?
- How many reads?
- How many writes?
- What is the read-to-write ratio?
- What is the peak traffic multiplier?
- What data grows fastest?
- What operation is most expensive?

### Data Reality
- What are the core entities?
- Which entity owns the source of truth?
- What needs indexing?
- What needs caching?
- What needs partitioning?
- What needs archival?

### Failure Reality
- What happens if the database is slow?
- What happens if the cache is stale?
- What happens if a queue backs up?
- What happens if a worker crashes?
- What happens if a third-party API fails?
- What happens during a traffic spike?

## Design Rules

Do not jump to microservices, Kubernetes, Kafka, Redis, or sharding unless the system pressure justifies them.

Every technology choice must be explained as:

```text
Problem → Constraint → Design choice → Tradeoff