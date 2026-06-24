---
title: Claude CLI quickstart
description: Install and set up the Claude Code command-line tool on Windows, macOS, and Linux.
tags: [claude-cli, getting-started, installation]
tools: [claude-cli]
status: published
owner: platform-team
last_reviewed: 2026-06-24
---

# Claude CLI quickstart

Install the Claude Code command-line tool and log in. The whole thing takes
about 5-10 minutes.

> The #1 gotcha on Windows is the PATH step. The installer reports "successfully
> installed," but the `claude` command will not work until you add it to your
> PATH. If you ever see "claude is not recognized," that is the cause.

## Prerequisites

- A paid Claude plan: Pro, Max, Team, or Enterprise (or an Anthropic
  Console/API account). Claude Code does not work on the free plan.
- Windows 10 (build 1809) or newer with at least 4 GB of RAM (for the Windows
  steps below), or macOS, Linux, or WSL.
- On Windows, use **PowerShell** (Start menu → search "PowerShell" or
  "Terminal"). You are in PowerShell if your prompt starts with `PS C:\`. If it
  shows `C:\` without `PS`, you are in Command Prompt — close it and open
  PowerShell instead.

> Already have the Claude desktop app? Claude Code is built into it under the
> **Code** tab — no terminal required. This guide is only for the standalone
> command-line version. See [CLI vs. desktop app](README.md#cli-vs-desktop-app).

## Steps (Windows / PowerShell)

1. Install the CLI. In PowerShell, run:

   ```powershell
   irm https://claude.ai/install.ps1 | iex
   ```

   You do not need to run PowerShell as Administrator. When it finishes you will
   see something like:

   ```text
   Claude Code successfully installed!
   Version: 2.1.179
   Location: C:\Users\<you>\.local\bin\claude.exe
   ```

   You will probably also see a warning that the install folder "is not in your
   PATH." That is expected — fix it in the next step.

2. Add Claude to your PATH (do not skip). The installer puts `claude.exe` into
   `%USERPROFILE%\.local\bin`, which Windows does not search by default. Run
   these two lines in PowerShell:

   ```powershell
   [Environment]::SetEnvironmentVariable("Path", [Environment]::GetEnvironmentVariable("Path", "User") + ";$env:USERPROFILE\.local\bin", "User")
   $env:Path += ";$env:USERPROFILE\.local\bin"
   ```

   The first line adds the folder to your PATH permanently, so every new
   terminal window finds `claude`. Run it once only — repeating it just adds
   harmless duplicate entries. The second line adds it to the current window so
   you can test right away without restarting.

   Prefer the UI? Open **System Properties → Environment Variables → Edit User
   PATH → New** and add the folder shown in the installer output (e.g.
   `C:\Users\<you>\.local\bin`), then restart your terminal.

3. Verify the install:

   ```powershell
   claude --version
   ```

   You should get a version number back (e.g. `2.1.179`). If you instead see
   "claude is not recognized," close PowerShell, open a fresh window, and try
   again — and double-check step 2.

4. Start Claude Code and log in. Change into a project folder, then launch it:

   ```powershell
   cd path\to\your\project
   claude
   ```

   The first launch opens your browser so you can sign in with your Claude
   account. After that, you are at the Claude prompt and ready to work. Type
   `/exit` to quit a session.

## macOS, Linux, or WSL

The install command is different, and you can skip the manual PATH step — the
script handles it:

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

Then open a new terminal and run `claude --version` to verify. Launch and login
work the same way as step 4 above.

## Install the Superpowers plugin (optional)

[Superpowers](https://github.com/obra/superpowers-marketplace) is a popular
community plugin that gives Claude Code a structured development workflow —
brainstorming, planning, test-driven development, systematic debugging, and
built-in code review.

The `/plugin` commands below are typed **inside a Claude Code session**, not in
PowerShell. Start a session with `claude` first.

1. Start a session if you are not already in one: `claude`.
2. Register the marketplace:

   ```text
   /plugin marketplace add obra/superpowers-marketplace
   ```

3. Install the plugin:

   ```text
   /plugin install superpowers@superpowers-marketplace
   ```

4. Type `/exit`, then relaunch with `claude`. Superpowers needs the restart to
   fully activate (it loads through a session-start hook).
5. Confirm it worked: run `/help` and look for new commands like
   `/superpowers:brainstorm`.

Once installed, the skills kick in automatically based on what you ask — for
example, describing a feature triggers the brainstorm → plan → implement flow on
its own. There is no config file to edit; you steer it by what you ask Claude to
do.

## Next steps

- Use Claude Code with this knowledge base: [Claude Code quickstart](../claude-code/quickstart.md).
- Official docs: <https://code.claude.com/docs/en/quickstart>.

## Troubleshooting

| Symptom | Cause | Fix |
| --- | --- | --- |
| `claude` is "not recognized" | PATH is not set | Complete step 2, then open a new terminal window |
| Worked once, then stopped being found | First window opened before the PATH change registered | Close and reopen the terminal |
| `The token '&&' is not a valid statement separator` | Ran a Command Prompt command in PowerShell | Use the PowerShell command (step 1) |
| `/plugin` is not recognized | Claude Code build is too old for plugins | Update it and restart your session (any 2.x version is fine) |
| Something else feels broken | Installation issue | Run `claude doctor` to diagnose |
