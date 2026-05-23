---
name: handoff
description: Write or update a HANDOFF.md so the next agent with fresh context can continue this work.
---

Create or update a `HANDOFF.md` in the current project root that lets a fresh agent immediately pick up where this session left off.

## Steps

**1. Check for existing handoff**

Look for `HANDOFF.md` in the current working directory (project root). If it exists, read it first — understand what was captured previously before overwriting anything.

**2. Gather context from this session**

Reflect on the current conversation and working state:
- What was the original goal or request?
- What has been completed so far?
- What approaches were tried? Which worked, which didn't and why?
- What is the immediate next action?
- Are there any blockers, open questions, or things to watch out for?

Also check `git log --oneline -10` and `git status` if in a git repo — recent commits and uncommitted changes are useful context.

**3. Write HANDOFF.md**

Use this structure:

```markdown
# Handoff

_Last updated: [date] — [brief one-line summary of where things stand]_

## Goal

What we're trying to accomplish overall.

## Current Progress

What has been completed. Be specific — file names, function names, decisions made.

## What Worked

Approaches, patterns, or tools that proved effective. Keep for next agent to reuse.

## What Didn't Work

Approaches that were tried and failed, and why. Prevents the next agent from repeating them.

## Next Steps

Ordered list of concrete actions to continue. The top item should be immediately actionable.

## Context & Gotchas

Anything else the next agent needs to know — environment quirks, non-obvious constraints, relevant files.
```

Keep it concise. Bullet points over prose. No padding.

**4. Report to the user**

Tell the user:
- The full file path to `HANDOFF.md`
- One sentence: "Start a new session with this file as context, or run `/spawn` to relaunch in this pane."
