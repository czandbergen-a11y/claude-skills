---
name: spawn
description: Write or update HANDOFF.md, then relaunch a fresh Claude Code session in this exact pane.
---

Same as `/handoff`, but after writing the file, replaces this session in-place with a fresh Claude Code session that opens with the handoff as context.

## Steps

**1–3. Write HANDOFF.md**

Follow the same steps as `/handoff`:
- Check for and read any existing `HANDOFF.md` first
- Gather context from this session (goal, progress, what worked/didn't, next steps, gotchas)
- Check `git log --oneline -10` and `git status` if in a git repo
- Write the file to the project root

**4. Respawn this pane**

Use `tmux respawn-pane -k` to kill this session and immediately start a fresh `claude` in the same pane, in the same directory, with HANDOFF.md as the opening context:

```bash
tmux respawn-pane -k -t "$TMUX_PANE" "cd '$(pwd)' && claude '/pickup'"
```

The new session starts in the same working directory, so it can read `HANDOFF.md` directly.

If `$TMUX_PANE` is unset (not in tmux), fall back to reporting the file path and instructing the user to start a new session manually.
