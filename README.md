# Personal agent configuration

This folder is the shared, tool-agnostic source for personal coding-agent guidance. Copilot CLI and Claude Code should reference `AGENTS.md` here rather than keep separate copies of the rules.

## Layout

- `AGENTS.md` contains concise defaults that apply across repositories.
- `guides/` contains task-specific guidance. Read a guide when its topic applies instead of loading every detail for every task.

## Per-project instructions

Put project-specific context in that repository's root `AGENTS.md`. Keep it complementary to these personal defaults: document the project's purpose, architecture, conventions, and actual build/test commands. Use nested `AGENTS.md` files for substantially different subprojects.

## Connecting tools

The current Windows setup uses:

- Copilot CLI's `COPILOT_CUSTOM_INSTRUCTIONS_DIRS` user environment variable to load this folder.
- `C:\Users\<user>\.copilot\copilot-instructions.md` as a pointer to this folder's `AGENTS.md`.
- `C:\Users\<user>\.claude\CLAUDE.md` as a pointer to the same `AGENTS.md`.

If this folder is cloned to a different location, update the environment variable and both tool-level pointer files. Restart terminals and agent sessions after changing them.

To point Copilot at the current checkout from PowerShell:

```powershell
[Environment]::SetEnvironmentVariable('COPILOT_CUSTOM_INSTRUCTIONS_DIRS', (Get-Location).Path, 'User')
```

This sets the directory for future processes; open a new terminal before launching Copilot.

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
