# Personal agent configuration

This folder is the shared, tool-agnostic source for personal coding-agent guidance. Copilot CLI and Claude Code should reference `AGENTS.md` here rather than keep separate copies of the rules.

## Quick setup with Copilot (Windows)

Start Copilot CLI with its working directory at this repository's root (normally `$HOME\repos\agent-config`), then paste this prompt:

```text
Set up this agent-config checkout for my Windows user account. Make the setup changes, not just a list of instructions. This Copilot session should be running from the repository root; resolve the checkout path from the current working directory rather than assuming a path from another machine.

First verify that the current directory is the agent-config root by checking for AGENTS.md, README.md, skills\, and .github\agents\. If it is not, stop before changing anything and tell me to reopen Copilot in the correct directory.

Then:
1. Set the user-level COPILOT_CUSTOM_INSTRUCTIONS_DIRS environment variable so this checkout's AGENTS.md is loaded as personal guidance across repositories. Preserve any other configured instruction directories and avoid duplicate entries. Also make the setting available to commands you run in this session so you can verify it; explain that new terminals and Copilot sessions are needed for the persistent user setting to take effect.
2. Update %USERPROFILE%\.copilot\settings.json to set "defaultPermissionMode": "assisted". Preserve every other setting. If the file exists but is invalid or cannot be safely merged, stop and report the problem rather than replacing it.
3. Register this checkout's skills directory with `copilot skill add "<checkout path>\skills"`. Do not register it twice if it is already present.
4. Ensure the global Claude Code instructions at %USERPROFILE%\.claude\CLAUDE.md include a reference to this checkout's AGENTS.md. Preserve existing instructions; do not replace the file.
5. Verify the saved user environment variable and settings.json values, and run `copilot instruction list` to check instruction discovery. Be clear about any checks that require a new terminal/session.

Do not modify repository files, install tools, or change my PowerShell profile. For agents in other repositories, tell me to launch Copilot with `--add-dir "<checkout path>"` unless my existing wrapper already does that.
```

## Layout

- `AGENTS.md` contains concise defaults that apply across repositories.
- `guides/` contains task-specific guidance. Read a guide when its topic applies instead of loading every detail for every task.

## Per-project instructions

Put project-specific context in that repository's root `AGENTS.md`. Keep it complementary to these personal defaults: document the project's purpose, architecture, conventions, and actual build/test commands. Use nested `AGENTS.md` files for substantially different subprojects.

## Initial setup (Windows)

Clone this repository to `$HOME\repos\agent-config` (or an equivalent `repos` folder under your home directory). Run the initial setup with the working directory set to this repository's root, so setup can use the current checkout path rather than assuming Thomas's machine-specific path.

The setup agent must update the user's global Copilot configuration, not just describe the changes:

1. Set the user-level `COPILOT_CUSTOM_INSTRUCTIONS_DIRS` environment variable to this repository's root directory. This makes the root `AGENTS.md` available as personal guidance across repositories. Derive the value from the current working directory; do not copy a path from another user's machine.
2. Set `defaultPermissionMode` to `assisted` in `%USERPROFILE%\.copilot\settings.json`, preserving any other existing settings. For example, merge in `"defaultPermissionMode": "assisted"`.
3. If this repository is not at `$HOME\repos\agent-config`, update the paths in the skill, agent, and Claude Code setup below to match the actual checkout.

For example, when running PowerShell from this repository's root:

```powershell
$AgentConfig = (Get-Location).Path
[Environment]::SetEnvironmentVariable('COPILOT_CUSTOM_INSTRUCTIONS_DIRS', $AgentConfig, 'User')
```

Open a new terminal after changing the environment variable. Verify that Copilot CLI discovers this repository's `AGENTS.md` with `copilot instruction list`.

## Connecting tools

The Windows setup uses:

- Copilot CLI's `COPILOT_CUSTOM_INSTRUCTIONS_DIRS` user environment variable to load this folder.
- `C:\Users\<user>\.claude\CLAUDE.md` as a pointer to the same `AGENTS.md`.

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
their `name` in `SKILL.md`.

## Registering personal agents

Keep personal Copilot CLI agents under `.github/agents/`. Add this repository when launching
Copilot from another repository so those agents are discovered:

```powershell
copilot --add-dir "$HOME\repos\agent-config"
```

The current Windows PowerShell profile's `copilot` wrapper already adds this directory. On a new
machine, or when launching Copilot without that wrapper, add `--add-dir` to the launch command.
Replace the path if this repository is checked out elsewhere. The Bead worker scripts also read
agent definitions from `.github/agents/` under `COPILOT_CUSTOM_INSTRUCTIONS_DIRS`.
