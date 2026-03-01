#!/bin/bash
# Claude Code Session Stats - Productivity & Sentiment Dashboard

HISTORY_PATTERN="$HOME/.claude/projects/*/*.jsonl"
TODAY=$(date +%Y-%m-%d)

# Find most recent session file
LATEST_SESSION=$(ls -t $HISTORY_PATTERN 2>/dev/null | head -1)

if [ -z "$LATEST_SESSION" ]; then
    echo "No Claude Code session history found"
    exit 1
fi

echo "=== Claude Code Session Stats (Today: $TODAY) ==="
echo ""
echo "Session: $(basename "$(dirname "$LATEST_SESSION")")"
echo ""

# Productivity metrics
echo "📊 Productivity:"
AGENT_USES=$(grep "$TODAY" $HISTORY_PATTERN 2>/dev/null | grep -c "subagent_type" || echo "0")
FILES_EDITED=$(grep "$TODAY" $HISTORY_PATTERN 2>/dev/null | grep -c '"tool":"Edit"' || echo "0")
FILES_WRITTEN=$(grep "$TODAY" $HISTORY_PATTERN 2>/dev/null | grep -c '"tool":"Write"' || echo "0")
FILES_READ=$(grep "$TODAY" $HISTORY_PATTERN 2>/dev/null | grep -c '"tool":"Read"' || echo "0")
BASH_CMDS=$(grep "$TODAY" $HISTORY_PATTERN 2>/dev/null | grep -c '"tool":"Bash"' || echo "0")

echo "  - Agent invocations: $AGENT_USES"
echo "  - Files edited: $FILES_EDITED"
echo "  - Files written: $FILES_WRITTEN"
echo "  - Files read: $FILES_READ"
echo "  - Bash commands: $BASH_CMDS"
echo ""

# Top agents used today
echo "🤖 Top Agents (Today):"
grep "$TODAY" $HISTORY_PATTERN 2>/dev/null | \
    grep -oP '"subagent_type":\s*"\K[^"]+' | \
    sort | uniq -c | sort -rn | head -5 | \
    awk '{printf "  - %-20s %2d uses\n", $2, $1}'
echo ""

# Sentiment analysis (frustration detection)
echo "😊 Sentiment:"
FRUSTRATION_MARKERS=$(grep "$TODAY" $HISTORY_PATTERN 2>/dev/null | \
    grep -iE '(wtf|fuck|shit|damn|broken|doesnt work|not working|frustrated|angry|pissed|error|failed|failure)' | \
    wc -l)

if [ "$FRUSTRATION_MARKERS" -gt 10 ]; then
    echo "  ⚠️  HIGH FRUSTRATION ($FRUSTRATION_MARKERS markers detected)"
    echo "  → Consider: Take a break, switch tasks, or ask for help"
elif [ "$FRUSTRATION_MARKERS" -gt 5 ]; then
    echo "  ⚠️  MODERATE FRUSTRATION ($FRUSTRATION_MARKERS markers)"
    echo "  → Watch for churn - are you stuck in a loop?"
else
    echo "  ✓ GOOD ($FRUSTRATION_MARKERS frustration markers)"
fi
echo ""

# Churn detection (same file edited multiple times)
echo "🔄 Churn Detection:"
REPEAT_EDITS=$(grep "$TODAY" $HISTORY_PATTERN 2>/dev/null | \
    grep '"tool":"Edit"' | \
    grep -oP '"file_path":"[^"]+' | \
    sort | uniq -c | \
    awk '$1 > 3 {count++} END {print count+0}')

if [ "$REPEAT_EDITS" -gt 2 ]; then
    echo "  ⚠️  CHURN DETECTED ($REPEAT_EDITS files edited 3+ times)"
    echo "  → You might be stuck. Try different approach or ask Claude to explain."
else
    echo "  ✓ NO CHURN"
fi
echo ""

# Error rate
echo "❌ Error Rate:"
TOTAL_TOOLS=$(grep "$TODAY" $HISTORY_PATTERN 2>/dev/null | grep -c '"tool":' || echo "1")
TOOL_ERRORS=$(grep "$TODAY" $HISTORY_PATTERN 2>/dev/null | grep -c '"error":' || echo "0")

if [ "$TOTAL_TOOLS" -gt 0 ]; then
    ERROR_PCT=$(awk "BEGIN {printf \"%.1f\", ($TOOL_ERRORS / $TOTAL_TOOLS) * 100}")
    if (( $(echo "$ERROR_PCT > 20" | bc -l) )); then
        echo "  ⚠️  HIGH ERROR RATE: $ERROR_PCT% ($TOOL_ERRORS/$TOTAL_TOOLS)"
        echo "  → Many tool failures - may indicate stuck state"
    elif (( $(echo "$ERROR_PCT > 10" | bc -l) )); then
        echo "  ⚠️  MODERATE ERROR RATE: $ERROR_PCT% ($TOOL_ERRORS/$TOTAL_TOOLS)"
    else
        echo "  ✓ LOW ERROR RATE: $ERROR_PCT% ($TOOL_ERRORS/$TOTAL_TOOLS)"
    fi
else
    echo "  - No tool use detected today"
fi
echo ""

# Overall session health
echo "🏥 Session Health:"
TOTAL_WARNINGS=0
[ "$FRUSTRATION_MARKERS" -gt 5 ] && ((TOTAL_WARNINGS++))
[ "$REPEAT_EDITS" -gt 2 ] && ((TOTAL_WARNINGS++))
(( $(echo "$ERROR_PCT > 15" | bc -l 2>/dev/null) )) && ((TOTAL_WARNINGS++))

if [ "$TOTAL_WARNINGS" -ge 2 ]; then
    echo "  🔴 STRUGGLING - Multiple warning signs detected"
    echo "  → Recommended: Take a break or ask for strategic help"
elif [ "$TOTAL_WARNINGS" -eq 1 ]; then
    echo "  🟡 WATCH - One warning sign detected"
    echo "  → Monitor next hour - if no progress, change approach"
else
    echo "  🟢 HEALTHY - Productive session, good flow"
fi
echo ""
