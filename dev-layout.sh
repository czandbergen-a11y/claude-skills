#!/bin/bash
# Creates a 6-pane dev layout: 3 Claude sessions (top) + 3 linked terminals (bottom)
#
#   ┌──────────┬──────────┬──────────┐
#   │ Claude 1 │ Claude 2 │ Claude 3 │  (70%)
#   ├──────────┼──────────┼──────────┤
#   │   Term 1 │   Term 2 │   Term 3 │  (30%)
#   └──────────┴──────────┴──────────┘
#
# Each Claude instance has CLAUDE_TERMINAL_PANE set to its paired terminal's
# pane ID so the Claude Code hook captures the right terminal's output.

# Step 1: Create 3 columns from the current pane
TOP1=$(tmux display-message -p '#{pane_id}')

tmux split-window -h -p 67 -t "$TOP1"
TOP2=$(tmux display-message -p '#{pane_id}')

tmux split-window -h -p 50 -t "$TOP2"
TOP3=$(tmux display-message -p '#{pane_id}')

# Step 2: Split each column into top (70%) and bottom (30%)
tmux split-window -v -p 30 -t "$TOP1"
BOT1=$(tmux display-message -p '#{pane_id}')

tmux split-window -v -p 30 -t "$TOP2"
BOT2=$(tmux display-message -p '#{pane_id}')

tmux split-window -v -p 30 -t "$TOP3"
BOT3=$(tmux display-message -p '#{pane_id}')

# Step 3: Launch claude in each top pane, linked to its terminal below
tmux send-keys -t "$TOP1" "CLAUDE_TERMINAL_PANE=$BOT1 claude" Enter
tmux send-keys -t "$TOP2" "CLAUDE_TERMINAL_PANE=$BOT2 claude" Enter
tmux send-keys -t "$TOP3" "CLAUDE_TERMINAL_PANE=$BOT3 claude" Enter

# Focus first terminal
tmux select-pane -t "$BOT1"
