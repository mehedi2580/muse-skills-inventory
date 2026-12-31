---
name: spec-kit
description: Spec-Driven Development (GitHub Spec Kit) — use for EVERY website build or coding task. Write the spec first, then plan, then tasks, then implement; code serves the specification, not the reverse.
---

# Spec Kit — Spec-Driven Development

Source: https://github.com/github/spec-kit (MIT). Installed 2026-12-12 at the user's request: "Kono site ba coding korar somoy ai skill ta use korba" — use this skill whenever building a site or coding.

## Core principle

Specifications don't serve code — code serves specifications. The spec is the source of truth; implementation is its expression. When requirements change, update the spec first, then the plan, then the code.

## Workflow (in order)

1. **Constitution** (`commands/constitution.md`, template `templates/constitution-template.md`) — project principles: stack, quality bar, non-negotiables. Set once per project; every later step must comply.
2. **Specify** (`commands/specify.md`, template `templates/spec-template.md`) — WHAT and WHY: user stories, functional requirements, acceptance criteria, edge cases. No tech choices here. Mark unknowns as [NEEDS CLARIFICATION] instead of guessing.
3. **Clarify** (`commands/clarify.md`) — resolve the [NEEDS CLARIFICATION] items with the user before planning. Ask only questions that change the build.
4. **Plan** (`commands/plan.md`, template `templates/plan-template.md`) — HOW: architecture, data model, API contracts, tech decisions with rationale traced back to spec requirements.
5. **Tasks** (`commands/tasks.md`, template `templates/tasks-template.md`) — break the plan into ordered, independently verifiable tasks with dependencies.
6. **Analyze** (`commands/analyze.md`) — cross-check spec vs plan vs tasks for gaps, contradictions, uncovered requirements before writing code.
7. **Checklist** (`commands/checklist.md`, template `templates/checklist-template.md`) — quality gates for the spec itself (completeness, testability, ambiguity).
8. **Implement** (`commands/implement.md`) — execute tasks in order; verify each against its acceptance criteria before moving on.
9. **Converge** (`commands/converge.md`) — after implementation, compare built code against the spec; list remaining gaps as new tasks until spec and code match.

## How to apply here

- New site/app/feature: run specify → clarify (only if real unknowns) → plan → tasks → implement → converge. Keep spec/plan/tasks files in the project repo (e.g. `specs/<feature>/spec.md`, `plan.md`, `tasks.md`).
- Small fix or tweak: a short spec note (what changes, acceptance check) is enough — don't bureaucratize a one-line fix, but never code a feature with no written spec.
- Read the relevant `commands/*.md` file before each phase; use the templates as the document structure.
- The user's existing rules still apply on top: best installed skill per task, free-only, audit-then-approve for design changes, verify live before claiming done.
