# claude-skills

Personal Claude Code skills and utilities for a better multi-session workflow.

## Skills (`commands/`)

Drop these into `~/.claude/commands/` to install. They become `/skill-name` slash commands in Claude Code.

### `/handoff`

Writes a `HANDOFF.md` to the project root summarizing where the session left off — goal, progress, what worked/didn't, next steps, and gotchas. Designed to be read by the next agent or a fresh session.

### `/pickup`

Reads `HANDOFF.md` from the current directory, internalizes the context, checks git drift, and picks up work immediately without re-asking for context.

### `/spawn`

Same as `/handoff`, but after writing the file it relaunches a fresh Claude Code session in the same tmux pane, automatically running `/pickup` to restore context.

**Workflow:**

```
/handoff → writes HANDOFF.md
/pickup  → reads it and continues
/spawn   → handoff + relaunch in one step
```

## Installing skills

```bash
cp commands/*.md ~/.claude/commands/
```

## Layout scripts

tmux layouts for multi-Claude workflows:

| Script | Description |
|---|---|
| `cc-layout.sh` | Single Claude Code session with a notes pane and observable terminal |
| `dev-layout.sh` | 6-pane layout: 3 Claude sessions (top) + 3 linked terminals (bottom) |
| `dev-layout-4.sh` | 4-session variant of the dev layout |
