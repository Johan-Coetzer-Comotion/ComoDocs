---
title: Environment preflight
description: Prove every layer of the build environment actually fires before you start the first build.
tags: [agentic-builds, setup, verification, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Environment preflight

## Goal

Before the first build, prove that every layer of the environment actually
fires. A gate that is installed but not firing is **worse** than no gate,
because it hands you false confidence. "Installed" is not "working", and the
only way to know the difference is to provoke each layer and watch it respond.

## The debugging loop

Throughout, work the loop **look → understand → act → verify**. Read what the
tool actually tells you; understand it before acting; then confirm the fix did
what you expected. Skimming for a green checkmark is how you miss a gate that
never ran.

## The checklist

- [ ] **Plugins enabled.** All three load; `/agents` lists the expected
  sub-agents; skills are registered.
- [ ] **`jq` reachable in Git Bash.** Run `which jq` *inside Git Bash*, not
  PowerShell. "Not installed" and "not on PATH" produce identical error
  messages — distinguish them.
- [ ] **`ctx` responds** inside Claude Code's execution environment.
- [ ] **Hooks actually fire.** Confirm a `PreToolUse` hook blocks an action
  (exit code 2). Do not infer this from green checkmarks — watch it block.
- [ ] **Branch protection on** the default branch, so the merge gate is
  structural.
- [ ] **Commit gate live** — `knip`, lint, and type-check wired into the commit
  hook, not a no-op.
- [ ] **Restart VS Code entirely** after any PATH or tool change. It inherits
  the environment captured when it launched, so a running editor will not see
  the change.

## Provoke failures, do not trust green

The most trustworthy proof that a gate works is watching it block. Deliberately
trigger each failure rather than assuming the absence of an error means the gate
fired. When you first prove the whole engine, do the same end to end: feed it a
contradictory spec, a deliberately broken test, and a task that exhausts its
retries, and confirm the pipeline fails *correctly* rather than silently.

## Related

- [Prerequisites and toolchain](agentic-build-prerequisites.md)
- [Install the engine](agentic-build-install-engine.md)
- [Create a new project](agentic-build-create-project.md)
- [Setup troubleshooting](../reference/agentic-build-setup-troubleshooting.md)
- [Glossary](../reference/agentic-build-glossary.md)
