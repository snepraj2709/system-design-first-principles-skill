## Purpose

This repository contains a reusable system design first-principles skill for Claude, Codex, and other coding agents.

## Working Rules

When editing this repository:

1. Preserve first-principles reasoning.
2. Do not add generic system design advice unless it explains cause and effect.
3. Every framework must connect:
   Problem → Constraint → Design choice → Tradeoff.
4. Keep examples interview-ready and production-aware.
5. Avoid tool worship. Kafka, Redis, Kubernetes, GraphQL, microservices, and sharding must only appear when justified by scale or failure constraints.

## File Rules

- Main skill instructions live in:
  `skills/system-design-first-principles/SKILL.md`

- Long references live in:
  `skills/system-design-first-principles/references/`

- Example outputs live in:
  `skills/system-design-first-principles/examples/`

- Templates live in:
  `skills/system-design-first-principles/templates/`

## Test Before Commit

After changing the skill, test it with at least these prompts:

Use the system-design-first-principles skill to design a URL shortener.
Use the system-design-first-principles skill to review this architecture: React frontend, Node.js backend, PostgreSQL database, Redis cache, BullMQ workers.
Use the system-design-first-principles skill to explain when Kafka is justified over a simple queue.