---
title: Setup troubleshooting
description: The common environment traps when setting up an agentic build, and how to tell them apart.
tags: [agentic-builds, reference, troubleshooting, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Setup troubleshooting

The setup traps and how to tell them apart. The debugging loop throughout is
**look → understand → act → verify**: read what the tool actually says,
understand it, then act — do not jump to a fix.

## Symptom table

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| A tool reports "not recognized" or "command not found" | Not installed, **or** installed but not on this shell's PATH | Confirm the install, then confirm it is on the PATH of the context you are using. The two causes give the *same* message. |
| `jq` works in PowerShell but the engine's hooks fail | `jq` not on the **Git Bash** PATH | Add `jq` to the Git Bash PATH. Hooks run under Git Bash, not PowerShell. |
| A `.sh` script opens in an editor instead of running | Run from PowerShell, which cannot execute `.sh` | Run it from Git Bash: `./scripts/<name>.sh`, or `bash scripts/<name>.sh`. |
| A `.sh` script reports "No such file or directory" | Wrong working directory — you are in a different repo | `pwd` to see where you are; `cd` to the correct repo. The shell prompt usually shows the folder. |
| A PATH change had no effect | VS Code captured its environment at launch | Restart VS Code entirely; its terminals inherit the old PATH until then. |
| `npm run <script>` cannot find a tool | Dependencies not installed on this clone | `npm install` first. `npm run` only exposes `node_modules/.bin`; it does not install anything. |
| A check passes locally but fails in CI, or vice versa | Different tool versions | Match the version pinned in `package.json`. "Installed" is not "the version that gates". |
| A gate shows green but did not actually run | Trusting checkmarks instead of provoking the failure | Deliberately trigger the failure to confirm the gate fires. |

## The named traps

A handful of these are worth committing to memory, because they recur:

- **"Not installed" vs. "not on PATH."** Identical error message, different
  bug. Always check which one you have before fixing.
- **PowerShell vs. Git Bash.** Distinct execution contexts. Node and npm tools
  run from PowerShell; `.sh` scripts and hooks run from Git Bash. They can also
  be sitting in different working directories.
- **VS Code captures its environment at launch.** A change to PATH is invisible
  to a running editor and its terminals until a full restart.
- **"Installed" is not "working."** A layer can be present and still not fire.
  Provoke each one and watch it respond.
- **Version drift.** The tool you tested with may not be the version that gates
  the repo. Test against the pinned version.

## Related

- [Prerequisites and toolchain](../guides/agentic-build-prerequisites.md)
- [Environment preflight](../guides/agentic-build-environment-preflight.md)
- [Install the engine](../guides/agentic-build-install-engine.md)
- [Glossary](agentic-build-glossary.md)
