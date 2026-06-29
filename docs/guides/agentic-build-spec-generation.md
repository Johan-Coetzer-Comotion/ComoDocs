---
title: Spec generation with OpenSpec
description: Turn an approved plan into a validated OpenSpec change that unlocks the build.
tags: [agentic-builds, openspec, spec, getting-started, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Spec generation with OpenSpec

## Goal

Produce a **validated OpenSpec change** for one feature and get it approved at
Gate A. That approved change is what lets any sub-agent touch application code —
in this workflow the spec is not documentation, it is the *key that unlocks the
build*. A hook physically blocks code edits until an approved, validated change
exists, so this phase is not paperwork: it is the thing that grants permission
to build at all.

## Where this sits in the flow

This is the spec-generation phase. It assumes the steps before it are done:

- the project is scaffolded and the engine preflight has passed (see
  [environment preflight](agentic-build-environment-preflight.md)), and
- you have run discovery in plan mode and have a **plan file** plus a
  `CONTEXT.md` (see [plan mode](agentic-build-plan-mode.md) and
  [discovery and grilling](agentic-build-discovery-grilling.md)).

It ends at Gate A. The build loop is downstream and is documented separately.

> **Plan vs. spec.** Plan mode produces a *plan file*, not a spec. OpenSpec is
> downstream of it: the plan does the exploring; the spec author converts the
> plan into testable deltas and validates them. **Gate A approves the spec, not
> the plan.**

## Before you start

- A scaffolded project with the engine installed and preflight green.
- A plan file and a `CONTEXT.md` from the discovery pass.
- Clarity on which capability (feature area) this change belongs to.

## How OpenSpec is laid out

OpenSpec keeps two things apart: what the system does **today**, and what a
single change **proposes**.

```text
openspec/
├── project.md              # conventions, tech stack, ubiquitous language
├── specs/                  # CURRENT TRUTH — what the system does today
│   └── <capability>/
│       ├── spec.md         # requirements + scenarios
│       └── design.md       # technical patterns
└── changes/                # PROPOSED CHANGE — one folder per feature
    ├── <change-name>/
    │   ├── proposal.md     # why / what / impact
    │   ├── design.md       # the design for this change
    │   ├── tasks.md        # implementation checklist (T001, T002, ...)
    │   └── specs/          # the requirement deltas
    └── archive/            # completed changes, dated
```

`project.md` and `specs/` are **durable** — they describe the project and grow
over time. Each feature lives as a **transient folder** under `changes/`, and is
folded into `specs/` and moved to `archive/` once it ships. You write a change;
you do not edit `specs/` by hand.

## The four steps

### 1. Start from the approved plan

You have already grilled the idea to a completeness bar and have a plan file.
Do not re-interrogate it from scratch. The one mechanical detail to know: **the
spec author writes files, and writing is blocked in plan mode**, so this step
happens in normal mode, not plan mode. (For the grilling itself, see
[discovery and grilling](agentic-build-discovery-grilling.md).)

### 2. Author the deltas in `WHEN / THEN / AND`

Requirements are written as observable behaviour, organised by capability, and
expressed as deltas — `ADDED`, `MODIFIED`, or `REMOVED` — against current truth.

```text
## ADDED Requirements
### Requirement: Team-scoped employee list
The system SHALL restrict the employee list to the manager's assigned teams.

#### Scenario: Manager with no assigned teams
- WHEN a manager with no assigned teams opens the employee list
- THEN the list returns zero employees
- AND no employee data from other teams is visible
```

Two rules make a delta good:

- **Each scenario is self-contained.** It must be readable on its own, with no
  reference to other scenarios or to the discovery conversation. This is the
  "every artifact stands alone" principle made literal.
- **Each scenario is directly traceable to a test.** If you cannot turn a
  scenario into a test, it is not specific enough yet — keep refining it.

The payoff: the same delta serves three readers. It is the human's checklist at
Gate A, the test author's source of truth, and the reviewer's scoring sheet. You
write the behaviour once.

### 3. Validate to green

Run the validator in strict mode:

```bash
openspec validate <change-name> --strict
```

Validation checks four things: spec validity, scenario isolation (each readable
with no outside reference), vocabulary consistency against `CONTEXT.md`, and the
absence of vague language — phrases like "handle appropriately", "as needed", or
"etc." that hide undecided behaviour. In `--strict` mode, warnings fail too.

```bash
openspec validate <change-name> --strict --json   # machine-readable form
```

The `--json` output is what the orchestrator consumes. **Validate before a human
ever looks at the spec.** Letting the tool catch the cheap holes is what lets
Gate A be spent on judgement — *is this the right thing to build?* — instead of
on spotting a stray "etc."

### 4. Gate A

A human reads the validated change and approves it. The question at this gate is
only: **is this the right thing to build?** Not how, and not whether the code is
good — those are Gate B and Gate C. (See [Gate A and the handoff](agentic-build-gate-a-handoff.md).)

## Writing scenarios that pass validation

A quick before-and-after. The first fails strict validation; the second passes.

```text
# Weak — vague, not testable
#### Scenario: Empty team
- WHEN a manager has no teams
- THEN handle the employee list appropriately

# Strong — observable, isolated, testable
#### Scenario: Manager with no assigned teams
- WHEN a manager with no assigned teams opens the employee list
- THEN the list returns zero employees
- AND no employee data from other teams is visible
```

Checklist for each scenario:

- It describes **observable behaviour**, not implementation.
- It stands alone — no "as above", no "same as the previous scenario".
- It uses the **exact vocabulary** from `CONTEXT.md`.
- It contains **no vague words** ("appropriately", "as needed", "etc.").

## Useful commands

```bash
openspec list                       # active changes
openspec list --specs               # current specifications
openspec show <change-name>         # change details  (--json for agents)
openspec validate <change> --strict # warnings also fail in strict mode
openspec view                       # interactive dashboard
openspec archive <change> --yes     # fold deltas into specs/, move to archive/
```

## Verify

You are done with this phase when:

- `openspec validate <change> --strict` passes with **no warnings**,
- **every scenario** maps to a test you could write without guessing, and
- the change is **approved at Gate A**.

## What you hand to the build

The build stage consumes a closed set of artifacts and never needs the
discovery conversation. This is the **handoff contract**:

- `CONTEXT.md` — ubiquitous language, entity model, decisions.
- the change folder — `proposal.md`, `design.md`, `tasks.md`, and the `specs/`
  deltas.
- orchestrator instructions — the run plan and dispatch rules.
- the STATE ledger — done / next / blocked.
- a kickoff prompt — the single instruction that starts the build.

Because everything durable lives in these files, a fresh orchestrator can read
the plan plus the ledger and resume exactly where the last session stopped. (The
contract is covered in full in [Gate A and the handoff](agentic-build-gate-a-handoff.md).)

## A note on tool versions

OpenSpec's command surface evolves. Treat the exact flags above (`--strict`,
`--json`, the `init` invocation) as worth a quick check against the current
OpenSpec docs before you rely on them.

## Related

- [Glossary](../reference/agentic-build-glossary.md) — definitions for delta,
  scenario, Gate A, handoff contract, and the rest.
- [Start here](agentic-build-start-here.md) — the full reading path.
- [Plan mode](agentic-build-plan-mode.md) — the read-only state this phase
  starts from.
- [Discovery and grilling](agentic-build-discovery-grilling.md) — how the plan
  and `CONTEXT.md` are produced.
- [Gate A and the handoff](agentic-build-gate-a-handoff.md) — Gate A and the
  handoff in full.
