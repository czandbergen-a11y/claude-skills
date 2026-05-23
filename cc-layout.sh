#!/bin/bash
# cc-layout: single Claude Code session with notes + observable terminal
#
#   ┌──────────────────┬──────────────┐
#   │                  │  claudenote  │
#   │   Claude Code    ├──────────────┤
#   │     ~55%         │   Terminal   │
#   │                  │    ~45%      │
#   └──────────────────┴──────────────┘
#
# CLAUDE_NOTES_PANE    → `! claudenote` opens nano in the middle pane
# CLAUDE_TERMINAL_PANE → Claude reads the far-right terminal on request via
#                        tmux capture-pane -t "$CLAUDE_TERMINAL_PANE" -p

CLAUDE_PANE=$(tmux display-message -p '#{pane_id}')

# Carve right 45% for notes + terminal column
NOTES_PANE=$(tmux split-window -h -p 45 -t "$CLAUDE_PANE" -P -F '#{pane_id}')

# Split that column horizontally: terminal on bottom, notes on top
TERMINAL_PANE=$(tmux split-window -v -p 50 -t "$NOTES_PANE" -P -F '#{pane_id}')

# Notes pane: show hint until claudenote sends content
tmux send-keys -t "$NOTES_PANE" \
  "printf '\\033[33m[notes — run ! claudenote in Claude to open session notes]\\033[0m\\n'" Enter

# Snapshot existing sessions before Claude starts so the watcher can identify the new one
SESSIONS_DIR="$HOME/.claude/sessions"
BEFORE_SESSIONS=$(ls "$SESSIONS_DIR" 2>/dev/null | sort)

# Launch Claude with both pane IDs in the environment
tmux send-keys -t "$CLAUDE_PANE" \
  "CLAUDE_NOTES_PANE=$NOTES_PANE CLAUDE_TERMINAL_PANE=$TERMINAL_PANE claude" Enter

# Background: detect new session file → push CLAUDE_CODE_SESSION_ID into tmux env
# and inject an export into companion pane shells so standalone `claudenote` works.
(
  TRIES=0
  while [ "$TRIES" -lt 30 ]; do
    sleep 1
    AFTER=$(ls "$SESSIONS_DIR" 2>/dev/null | sort)
    NEW_FILE=$(comm -13 \
      <(echo "$BEFORE_SESSIONS" | grep -v '^$') \
      <(echo "$AFTER"           | grep -v '^$') | head -1)
    if [ -n "$NEW_FILE" ]; then
      SID=$(python3 -c \
        "import json,sys; print(json.load(open(sys.argv[1])).get('sessionId',''))" \
        "$SESSIONS_DIR/$NEW_FILE" 2>/dev/null)
      if [ -n "$SID" ]; then
        tmux setenv CLAUDE_CODE_SESSION_ID "$SID"
        tmux setenv CLAUDE_NOTES_PANE "$NOTES_PANE"
        tmux send-keys -t "$NOTES_PANE" \
          " export CLAUDE_CODE_SESSION_ID=$SID CLAUDE_NOTES_PANE=$NOTES_PANE" Enter
        tmux send-keys -t "$TERMINAL_PANE" \
          " export CLAUDE_CODE_SESSION_ID=$SID CLAUDE_NOTES_PANE=$NOTES_PANE" Enter
      fi
      break
    fi
    TRIES=$((TRIES + 1))
  done
) &

# Land on the terminal pane so it's ready immediately
tmux select-pane -t "$TERMINAL_PANE"
