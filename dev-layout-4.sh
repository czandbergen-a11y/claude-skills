#!/bin/bash
# Creates a 12-pane dev layout: 4 Claude sessions + 4 notes panes + 4 terminals
#
#   ┌──────────┬──────────┬──────────┬──────────┐
#   │  Notes 1 │  Notes 2 │  Notes 3 │  Notes 4 │  20%
#   ├──────────┼──────────┼──────────┼──────────┤
#   │ Claude 1 │ Claude 2 │ Claude 3 │ Claude 4 │  60%
#   ├──────────┼──────────┼──────────┼──────────┤
#   │   Term 1 │   Term 2 │   Term 3 │   Term 4 │  20%
#   └──────────┴──────────┴──────────┴──────────┘
#
# Each Claude pane has CLAUDE_TERMINAL_PANE and CLAUDE_NOTES_PANE set.
# Run `! claudenote` inside a Claude session to open notes in the linked notes pane.

# Starting panes become the Notes row (top 20%)
NOTE1=$(tmux display-message -p '#{pane_id}')

# Build 4 equal columns
NOTE2=$(tmux split-window -h -p 75 -t "$NOTE1" -P -F '#{pane_id}')
NOTE3=$(tmux split-window -h -p 67 -t "$NOTE2" -P -F '#{pane_id}')
NOTE4=$(tmux split-window -h -p 50 -t "$NOTE3" -P -F '#{pane_id}')

# Split each column: Notes stays at top 20%, Claude gets middle 60%, Terminal gets bottom 20%
# -p 80 carves 80% off below the notes pane; then -p 25 splits that into 60%+20%
MID1=$(tmux split-window -v -p 80 -d -t "$NOTE1" -P -F '#{pane_id}')
BOT1=$(tmux split-window -v -p 25 -d -t "$MID1" -P -F '#{pane_id}')

MID2=$(tmux split-window -v -p 80 -d -t "$NOTE2" -P -F '#{pane_id}')
BOT2=$(tmux split-window -v -p 25 -d -t "$MID2" -P -F '#{pane_id}')

MID3=$(tmux split-window -v -p 80 -d -t "$NOTE3" -P -F '#{pane_id}')
BOT3=$(tmux split-window -v -p 25 -d -t "$MID3" -P -F '#{pane_id}')

MID4=$(tmux split-window -v -p 80 -d -t "$NOTE4" -P -F '#{pane_id}')
BOT4=$(tmux split-window -v -p 25 -d -t "$MID4" -P -F '#{pane_id}')

# Notes panes: show a hint until claudenote sends content
for pane in "$NOTE1" "$NOTE2" "$NOTE3" "$NOTE4"; do
  tmux send-keys -t "$pane" "printf '\\033[33m[notes — run ! claudenote in Claude below to open session notes]\\033[0m\\n'" Enter
done

# Launch Claude in each middle pane, linked to its terminal and notes panes
tmux send-keys -t "$MID1" "CLAUDE_TERMINAL_PANE=$BOT1 CLAUDE_NOTES_PANE=$NOTE1 claude" Enter
tmux send-keys -t "$MID2" "CLAUDE_TERMINAL_PANE=$BOT2 CLAUDE_NOTES_PANE=$NOTE2 claude" Enter
tmux send-keys -t "$MID3" "CLAUDE_TERMINAL_PANE=$BOT3 CLAUDE_NOTES_PANE=$NOTE3 claude" Enter
tmux send-keys -t "$MID4" "CLAUDE_TERMINAL_PANE=$BOT4 CLAUDE_NOTES_PANE=$NOTE4 claude" Enter

# Focus first terminal
tmux select-pane -t "$BOT1"
