---
title: The orchestration model
description: How the orchestrator coordinates single-purpose sub-agents through a uniform file-path contract.
tags: [agentic-builds, concept, orchestration, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# The orchestration model

## The orchestrator

The orchestrator holds two things and two things only: the **dispatch plan**
(the task or slice index plus dependency order) and a **STATE ledger** (done /
in-progress / blocked). It launches every sub-agent automatically as the
pipeline advances — you do not dispatch sub-agents by hand. It runs independent
tasks in parallel where dependencies allow and sequentially where they do not,
records each outcome to STATE, and terminates each agent.

It never writes code. A hook enforces this, which is what keeps its judgement
clear and its context light enough to run a long build end to end.

## Sub-agents

A sub-agent is launched fresh, loads only the skills it needs, reads named file
paths, writes its output to disk, and returns only a short status object plus
the paths it produced. It carries no conversation history. This is what keeps
the orchestrator from ever ingesting walls of generated code.

## The output contract

Every sub-agent returns the same shape. This uniformity is what keeps the
orchestrator light enough to run start to finish.

```json
{
  "status": "done | blocked | failed",
  "task": "<task id>",
  "artifacts": ["<path>", "..."],
  "summary": "<= 3 lines, no code",
  "blocking_reason": "<only when status != done>"
}
```

The orchestrator composes each dispatch by passing **input file paths + the task
id + the contract** — never pasted file contents.

## Skills do not inherit

A sub-agent does **not** inherit the parent session's skills. Each agent
definition must declare the skills it needs in its own frontmatter; the skill
content is injected at that agent's startup. This is the "load only the skills
it needs" principle made literal — and getting it wrong is a *silent*
correctness bug, such as an implementer running with no TDD skill loaded.

## The roster, in brief

There are two tiers. A **standard roster** is always present: orchestrator, spec
author, designer, task planner, test author, implementer, verifier, reviewer,
fixer, archivist. A **build-when-needed** tier is spawned only when a trigger
fires: security reviewer, complexity auditor, refactor planner, accessibility
checker, performance profiler, integration/E2E test author, debugger, and a
migration/DB specialist, plus ad-hoc roles the orchestrator defines on the fly.

For the planning and spec phases, the agents that matter are the **spec author**
(brief → validated OpenSpec change) and, at the design gate, the **designer**
and **task planner**. The rest belong to the build loop and are detailed in the
build-phase docs (forthcoming). Every spawned agent is bound by the same
contract, inherits all hook-enforced guardrails, and is recorded as a ledger
event — so "spawn freely" never becomes a hole in the discipline.

## Related

- [What an agentic build is](agentic-build-principles.md)
- [The two environments: cockpit and build](agentic-build-two-environments.md)
- [Spec generation with OpenSpec](../guides/agentic-build-spec-generation.md)
- [Glossary](../reference/agentic-build-glossary.md)
