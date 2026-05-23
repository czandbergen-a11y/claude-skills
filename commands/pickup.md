---
name: pickup
description: Look for HANDOFF.md in the working directory and use its content to restore context and continue from where the previous session left off.
---

Read the `HANDOFF.md` in the current working directory and orient yourself to continue the work.

## Steps

**1. Find and read HANDOFF.md**

Look for `HANDOFF.md` in the current working directory. If it doesn't exist, say so clearly and stop.

**2. Internalize the context**

From the file, extract:
- The overall goal
- What has already been completed
- What was tried and failed (don't repeat these)
- The immediate next step
- Any gotchas or constraints

**3. Check current state**

If in a git repo, run `git log --oneline -5` and `git status` to see if anything changed since the handoff was written. Note any drift.

**4. Report and proceed**

Tell the user:
- One-sentence summary of where things stand
- The immediate next action you're about to take

Then proceed directly — don't ask for confirmation unless there's genuine ambiguity.
