---
title: Agentic build glossary
description: Definitions of the core terms used across the agentic-build documentation.
tags: [agentic-builds, reference, glossary]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Agentic build glossary

The vocabulary of the agentic-build workflow. Read this before the guides — the
other docs assume these terms. Listed alphabetically.

| Term | What it means |
| --- | --- |
| **Agentic build** | An app build run by an orchestrator that dispatches single-purpose AI sub-agents through deterministic gates, with a human owning direction and three approval checkpoints. Consistency comes from a consistent pipeline, not from any one prompt. |
| **App** | The thing being built, and everything specific to it (its domain, conventions, spec library). Kept separate from the engine so the engine can be reused. |
| **Archivist** | The sub-agent that, after a feature merges, folds its spec into current truth, updates the build log, and records the approval. |
| **Build engine (the engine)** | The reusable build machinery, kept outside any single app so it can be improved centrally. Delivered as three Claude Code plugins. Contrast with the app. |
| **`build-engine-marketplace`** | The repository holding the engine plugins and the catalogue Claude Code reads. Its internal marketplace name is `build-engine`. |
| **`build-template`** | The GitHub template repository cloned once per app. It arrives pre-wired with spec folders, settings, and hooks so a fresh clone is ready to build. |
| **Clean context** | Running an agent with no knowledge of another agent's reasoning. The reviewer works this way — it sees only the spec, the diff, and the tests, so the author never grades its own work. |
| **Cockpit** | A Claude Project (claude.ai): where you shape ideas, learn, decide at gates, and produce deliverables. Cross-build memory lives here. Contrast with the build. |
| **`CONTEXT.md`** | The ubiquitous-language document produced during discovery: project vocabulary, the entity model, and key decisions. Every agent reads it first, which keeps naming consistent and cuts token cost. |
| **`ctx`** | The observability CLI (ships with the `project-context` plugin) that reports where the pipeline is and serves project facts on demand, so agents pull context only when needed. |
| **Delta** | A single change to the spec, expressed as `ADDED`, `MODIFIED`, or `REMOVED` requirements. Specs are written as deltas against current truth, not as whole-document rewrites. |
| **`dependency-cruiser`** | A tool that enforces architectural boundary rules (for example, one layer may not import another). Deterministic; run as a gate. |
| **Designer** | The sub-agent that defines architecture, module boundaries, and public interfaces before any code is written. Its output underpins Gate B. |
| **Fixer** | The sub-agent that repairs *only* the issues a check or review flagged, adds a regression test per fix, and commits once. It never roams beyond the flagged issues. |
| **Gate A** | The human checkpoint after the spec is drafted and grilled. The question: *is this the right thing to build?* |
| **Gate B** | The human checkpoint after the design and task plan are written. The question: *is this the right way to build it?* It carries much of the review weight. |
| **Gate C** | The human checkpoint when a change is verified and reviewed. The question: *does it actually ship?* Made structural by branch protection. |
| **Guardrail pack** | The swappable plugin holding the quality rules for a stack (linting, complexity caps, boundaries, the reviewer). Changing stacks swaps the pack. |
| **Handoff contract** | The closed set of artifacts the build stage consumes: `CONTEXT.md`, the change folder, orchestrator instructions, the STATE ledger, and a kickoff prompt. It makes a build resumable without the discovery conversation. |
| **Hook** | A shell script Claude Code runs around a tool call. A `PreToolUse` hook can block an action by exiting with code 2 and feeding the reason back. Hooks enforce rules mechanically, not by asking an agent to cooperate. |
| **Implementer** | The sub-agent that writes the minimum code to make a task's tests pass. It may not modify the tests. |
| **`knip`** | The tool that builds the whole module graph and finds unused files, exports, and dependencies — the dead-code class that linting misses. Wired into the commit gate. |
| **Ledger (STATE ledger)** | The orchestrator's append-only record of every dispatch, decision, gate, and artifact. The audit trail, and what makes a run resumable. |
| **OpenSpec** | The specification format and source of truth for a build. The spec is not documentation — it is the key that unlocks the build: no code may be written without an approved, validated change. |
| **Orchestrator** | The single agent that plans, dispatches sub-agents, verifies their output, and runs the gates. It never writes code (a hook enforces this), which keeps its judgement clear and its context light over a long run. |
| **Plan mode** | An enforced read-only state in Claude Code for deciding *what* and *how*: it can read, search, and write a plan file, but `Write`, `Edit`, and mutating `Bash` are blocked. The recommended default while learning. |
| **Plugin** | A unit Claude Code installs (a manifest plus optional agents, skills, hooks, and MCP config). The engine ships as three: `build-orchestrator`, `guardrail-pack-ts-next`, and `project-context`. |
| **Preflight** | The start-of-project checklist that proves each layer actually fires (`jq` reachable, `ctx` responds, hooks block, branch protection on) instead of trusting green checkmarks. |
| **Reviewer** | The sub-agent that independently scores a change against the spec, in a clean context. Defaults to a fresh Claude instance; swappable to another model for high-assurance work. |
| **RLS (Row-Level Security)** | Database-enforced rules (Postgres / Supabase) that restrict which rows a user can read or write. The durable backstop for tenancy and ownership; tested explicitly and non-negotiably. |
| **Scenario** | A single, self-contained behaviour in a spec, written `WHEN/THEN/AND` and directly traceable to a test. If it cannot become a test, it is not specific enough yet. |
| **Spec author** | The sub-agent that turns an approved plan into an OpenSpec change with machine-checkable acceptance criteria, and validates its own output. |
| **Sub-agent** | A single-purpose agent the orchestrator launches fresh. It loads only the skills it needs, reads named file paths, writes its output to disk, and returns only a short status object plus the paths it produced. |
| **Task planner** | The sub-agent that turns a design into ordered tasks, each naming the files touched, the test that proves it, and whether it is parallel-safe. |
| **TDD (test-driven development)** | Write a failing test, write the minimum code to pass it, then refactor. The backbone of the build loop. |
| **Test author** | The sub-agent that writes a task's tests first and proves they fail before any implementation exists. |
| **Ubiquitous language** | A single agreed vocabulary for the project's domain, captured in `CONTEXT.md` so humans and agents name things the same way. |
| **Verifier** | The step (or thin sub-agent) that runs the deterministic checks in cost-ascending order and reads their structured reports. |
| **`WHEN / THEN / AND`** | The format for a spec scenario: `WHEN` a trigger occurs, `THEN` an observable outcome holds, `AND` any further conditions. Keeps requirements testable and unambiguous. |

## Related

- [Start here](../guides/agentic-build-start-here.md) — the reading path these
  terms support.
