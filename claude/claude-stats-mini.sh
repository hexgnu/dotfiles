#!/bin/bash
# Minimal version for tmux status bar - shows sentiment emoji

HISTORY_PATTERN="$HOME/.claude/projects/*/*.jsonl"
TODAY=$(date +%Y-%m-%d)

FRUSTRATION=$(grep "$TODAY" $HISTORY_PATTERN 2>/dev/null | \
    grep -iEc '(wtf|fuck|shit|broken|not working|error|failed)' || echo "0")

if [ "$FRUSTRATION" -gt 10 ]; then
    echo "😡"
elif [ "$FRUSTRATION" -gt 5 ]; then
    echo "😐"
else
    echo "😊"
fi
