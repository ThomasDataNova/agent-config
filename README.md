# Personal agent configuration

This folder is the shared, tool-agnostic source for personal coding-agent guidance. Copilot CLI and Claude Code should reference `AGENTS.md` here rather than keep separate copies of the rules.
The setup below makes `AGENTS.md` available in both clients; the skills and custom agents in this checkout are configured for Copilot CLI. Copilot sessions launched without the PowerShell wrapper need the explicit `--add-dir` argument described below.

## Setup or update with Copilot (Windows)

Use the same prompt for a fresh setup or to bring an older setup up to date. Start Copilot CLI with its working directory at this repository's root (normally `$HOME\repos\agent-config`), then paste this prompt:

```text
Set up or update this agent-config checkout for my Windows user account to match the requirements below. Make the changes, not just a list of instructions. Reconcile existing configuration idempotently: preserve unrelated settings and content, avoid duplicates, and update stale entries only when they clearly refer to a previous location of this same checkout. This Copilot session should be running from the repository root; resolve the checkout path from the current working directory rather than assuming a path from another machine.

First verify that the current directory is the agent-config root by checking for AGENTS.md, README.md, skills\, and .github\agents\. If it is not, stop before changing anything and tell me to reopen Copilot in the correct directory.

Then:
1. Set the user-level COPILOT_CUSTOM_INSTRUCTIONS_DIRS environment variable so this checkout's AGENTS.md is loaded as personal guidance across repositories. Its entries are comma-separated, including on Windows. Preserve other configured instruction directories, replacing only an entry that clearly refers to a previous location of this same checkout, and avoid duplicate entries. Also make the setting available to commands you run in this session so you can verify it; explain that new terminals and Copilot sessions are needed for the persistent user setting to take effect.
2. Update %USERPROFILE%\.copilot\settings.json to set "defaultPermissionMode": "assisted". Preserve every other setting. If the file exists but is invalid or cannot be safely merged, stop and report the problem rather than replacing it.
3. Ensure this checkout's skills directory is registered exactly once with `copilot skill add "<checkout path>\skills"`. Update an entry that clearly refers to a previous location of this same checkout; preserve unrelated skill directories.
4. Inspect the current-user PowerShell profile used to launch Copilot. Ensure its `copilot` wrapper passes `--add-dir "<checkout path>"` on every invocation and forwards all supplied arguments. If it already does, leave it unchanged; otherwise update or add the wrapper while preserving existing profile content and behavior. If that cannot be done safely, stop and report why.
5. Ensure the global Claude Code instructions at %USERPROFILE%\.claude\CLAUDE.md include a reference to this checkout's AGENTS.md. Update a reference that clearly points to a previous location of this same checkout; preserve all other instructions.
6. Run `.\scripts\smoke-test.ps1` from this checkout after making the changes. Fix any failed checks and rerun it until it passes. The script creates and removes a disposable repository outside this checkout, uses the saved user environment variable to simulate a new terminal, and checks configuration plus Copilot instruction and skill discovery from that repository. It does not change user settings.
7. Launch Copilot through the PowerShell wrapper from a different project and use `/agent` to confirm this checkout's custom agents appear. Verify the Claude Code pointer from a different project in a new Claude Code session. These interactive discovery checks are not covered by the script. Report the script result and each interactive check separately, including anything you could not verify; do not claim a static configuration check proves live discovery.

Do not modify repository files or install tools. Preserve unrelated PowerShell profile content. If Copilot is launched without the profile wrapper, tell me to use `copilot --add-dir "<checkout path>"`.
```

## Layout

- `AGENTS.md` contains concise defaults that apply across repositories.
- `guides/` contains task-specific guidance. Paths to guides in `AGENTS.md` refer to this checkout, not the project being edited. Read a guide when its topic applies instead of loading every detail for every task.
- `skills/` and `.github/agents/` contain Copilot CLI skills and custom agents.

## What each client receives

| Component | Copilot CLI | Claude Code |
| --- | --- | --- |
| Personal `AGENTS.md` | Loaded through `COPILOT_CUSTOM_INSTRUCTIONS_DIRS` | Referenced from the global `CLAUDE.md` |
| `guides/` | Read on demand via pointers in `AGENTS.md` | Read on demand via the same pointers |
| `skills/` | Registered separately with `copilot skill add` | Not registered by this setup |
| `.github/agents/` | Discovered when launched with `--add-dir` (including the PowerShell wrapper) | Not registered by this setup |
| Tool servers | Not installed by this checkout | Not installed by this checkout |

Only the personal instructions are intended to be loaded in every session; guides are conditional, and skills, agents, and tools require the client-specific setup described here.

## Per-project instructions

Put project-specific context in that repository's root `AGENTS.md`. Keep it complementary to these personal defaults: document the project's purpose, architecture, conventions, and actual build/test commands. Use nested `AGENTS.md` files for substantially different subprojects.

## Setup and updates (Windows)

Clone or update this repository under `$HOME\repos\agent-config` (or an equivalent `repos` folder under your home directory). For both new and existing installations, use the single prompt in [Setup or update with Copilot (Windows)](#setup-or-update-with-copilot-windows) from this repository's root, so it uses the current checkout path rather than assuming a path from another machine.

The prompt above is the single procedure for first-time setup and updates. Run it from this repository's root so it derives the correct checkout path and reconciles the user's existing settings without replacing unrelated configuration. Do not replace the environment variable wholesale if it already contains other instruction directories.

Open a new terminal after changing the environment variable or profile. The setup prompt runs `.\scripts\smoke-test.ps1` to check cross-project Copilot instruction and skill discovery; finish its interactive agent and Claude Code checks in new sessions. `copilot instruction list` alone does not check skills or agents.

## Connecting tools

The Windows setup uses:

- Copilot CLI's `COPILOT_CUSTOM_INSTRUCTIONS_DIRS` user environment variable to load this folder.
- `C:\Users\<user>\.claude\CLAUDE.md` as a pointer to the same `AGENTS.md`.

This checkout does not install or configure tool servers (such as MCP servers). Available tools come from the coding agent and its host configuration; instructions and skills should check for required tools when invoked rather than assume they are present.

Treat additional tools as opt-in capabilities for the client and project that need them:

1. Choose the specific capability and configure its server using that client's supported settings; registering it for Copilot CLI does not register it for Claude Code.
2. Limit access to the repositories, environments, and operations needed for the task. Prefer read-only access until writes are required and authorized; avoid granting broad access to every session by default.
3. Keep credentials in the client's credential store or environment, not this checkout. In a session in the target project, confirm the tool is available with the intended scope before relying on it; remove access when it is no longer needed.

Do not rely on an absolute `@` reference from `%USERPROFILE%\.copilot\copilot-instructions.md` to load this repository's `AGENTS.md`; Copilot CLI does not load absolute paths in file references. Use the user-level `COPILOT_CUSTOM_INSTRUCTIONS_DIRS` setting above. If this folder is moved, update that variable and the Claude Code pointer. Restart terminals and agent sessions after changing them.

## Registering personal skills

Keep personal Copilot CLI skills under `skills/<name>/SKILL.md` in this repository. After cloning
or moving this repository, register the directory once for the current user:

```powershell
copilot skill add "$HOME\repos\agent-config\skills"
```

Replace the path if the repository is checked out elsewhere. Copilot stores the directory in
`%USERPROFILE%\.copilot\settings.json` under `skillDirectories`. Reload the skill catalog with
`/skills reload` in an open Copilot session. Skills are available as slash commands named after
their `name` in `SKILL.md`. For a PR targeting a non-default branch, use
`/pr-description origin/release` to compare against that branch.

## Registering personal agents

Keep personal Copilot CLI agents under `.github/agents/`. The PowerShell `copilot` wrapper set up
above adds this repository when launching from another repository. When launching without that
wrapper, add the repository explicitly so its agents are discovered:

```powershell
copilot --add-dir "$HOME\repos\agent-config"
```

Replace the path if this repository is checked out elsewhere. The Bead worker scripts also read
agent definitions from `.github/agents/` under `COPILOT_CUSTOM_INSTRUCTIONS_DIRS`.
