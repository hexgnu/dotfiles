# Claude Code Configuration

> **Philosophy:** "Less but better" (Dieter Rams)
> Minimal, high-quality, data-driven Claude Code configuration

## What's Included

### 🤖 Agents (19 core specialists)

**Hot Tier** - Your most-used specialists:
- `code-reviewer`, `typescript-pro`, `ruby-pro`, `csharp-pro`
- `prompt-engineer`, `ai-engineer`, `ml-engineer`
- `dx-optimizer`, `security-auditor`

**Warm Tier** - Regular helpers:
- `backend-architect`, `frontend-developer`

**Essentials** - Critical tools:
- `test-automator`, `debugger`, `deployment-engineer`
- `python-pro`, `javascript-pro`, `database-optimizer`
- `lean-operator`, `lean-strategic-pm`

**Note:** All 86 agents remain in `~/.claude/agents/` locally (440KB total). This dotfiles config syncs only the hot/warm core (~19 agents, ~100KB) for portability.

### 🛠️ Skills (3 total)

**TACHES Meta-Prompting:**
- `create-plans/` - Hierarchical planning (BRIEF → ROADMAP → PLAN → SUMMARY)
- `create-meta-prompts/` - Multi-stage workflow prompts with dependency detection

**Custom:**
- `linkedin-hook-generator/` - Viral LinkedIn post hooks

### ⚡ Commands (2 total)

**TACHES Prompt Engineering:**
- `/create-prompt` - Guided prompt creation with XML structure, adaptive questioning
- `/run-prompt` - Execute prompts with parallel/sequential support, archival

### 📊 Productivity Tools (3 scripts)

- `claude-stats.sh` - TUI dashboard showing productivity metrics, sentiment, churn detection
- `claude-stats-mini.sh` - Minimal sentiment emoji for tmux status bar
- `install.sh` - Sync configuration to ~/.claude (preserves local agents & project history)

## Installation

```bash
cd ~/git/personal/dotfiles/claude
./install.sh
```

This syncs:
- ✓ 19 core agents to ~/.claude/agents/ (preserves local extras)
- ✓ 3 skills to ~/.claude/skills/
- ✓ 2 commands to ~/.claude/commands/
- ✓ settings.json
- ✗ Does NOT touch project history, logs, or session data

## Productivity Tracking

### Quick Stats

```bash
# Add to ~/.bashrc for persistent alias
alias claude-stats='~/git/personal/dotfiles/claude/claude-stats.sh'

# Run anytime
claude-stats
```

**Shows:**
- 📊 Productivity: Agent uses, files edited/read, bash commands
- 🤖 Top agents used today
- 😊 Sentiment: Frustration detection (high/moderate/good)
- 🔄 Churn: Repeated edits to same files (stuck indicator)
- ❌ Error rate: Tool failure percentage
- 🏥 Session health: Overall assessment with recommendations

**When to check:**
- Feeling stuck or frustrated
- After a long session
- When progress feels slow

**Actionable alerts:**
- 🔴 **STRUGGLING**: Take a break or ask for strategic help
- 🟡 **WATCH**: Monitor next hour, change approach if no progress
- 🟢 **HEALTHY**: Keep going, good flow!

### Tmux Status Bar (Optional)

Add to `~/.tmux.conf`:

```bash
set -g status-right '#(~/git/personal/dotfiles/claude/claude-stats-mini.sh) %H:%M'
```

Shows: 😊 (good) | 😐 (moderate frustration) | 😡 (high frustration)

## Meta-Prompting with TACHES

### Create Prompts

```bash
# Interactive guided creation
/create-prompt

# With description
/create-prompt Build user authentication with JWT
```

**Features:**
- Adaptive questioning based on task type (coding/analysis/research)
- XML-structured prompts with objective, context, requirements
- Extended thinking triggers for complex tasks
- Automatic numbering: ./prompts/001-[name].md, 002-[name].md

### Execute Prompts

```bash
# Run latest prompt
/run-prompt

# Run specific prompt
/run-prompt 005

# Run multiple prompts in parallel
/run-prompt 005 006 007 --parallel

# Run sequentially (for dependencies)
/run-prompt 005 006 007 --sequential
```

**Features:**
- Fresh sub-agent context for each prompt
- Automatic archival to ./prompts/completed/
- Git commits after execution
- Dependency detection for multi-prompt workflows

### Hierarchical Planning

```bash
# Invoke the skill
create-plans
```

**Workflow:**
1. **BRIEF.md** - Human vision & current state
2. **ROADMAP.md** - Phase structure (2-3 tasks per phase)
3. **PLAN.md** - Executable prompt (IS the prompt, not transformed)
4. **SUMMARY.md** - Outcome (exists = phase complete)

**Philosophy:**
- Solo developer + Claude as builder
- Plans ARE prompts (PLAN.md executes directly)
- 2-3 tasks per phase (atomic, high-quality)
- Autonomous execution via subagents
- Deviation rules embedded (auto-fix bugs, ask about architecture)

## Maintenance

### Ad-Hoc (When You Feel Like It)

**Check actual usage:**
```bash
grep -h "subagent_type" ~/.claude/projects/*/*.jsonl 2>/dev/null | \
  grep -oP '"subagent_type":\s*"\K[^"]+' | \
  sort | uniq -c | sort -rn
```

**Archive cold agents:**
```bash
# Agents unused for 6+ months
mv ~/.claude/agents/[unused].md ~/.claude/agents-archive/
```

**Check for TACHES updates:**
```bash
# Clone to /tmp to review
git clone https://github.com/glittercowboy/taches-cc-resources.git /tmp/taches-latest
cd /tmp/taches-latest
git log --oneline --since="[last-check-date from SOURCES.md]"

# Manually copy interesting additions to dotfiles/claude/
# Update SOURCES.md with new check date
# Run ./install.sh to sync
```

**Add new discoveries:**
```bash
# Found a great new agent/skill/command?
cp [new-thing].md ~/git/personal/dotfiles/claude/[agents|skills|commands]/
./install.sh
git add claude/ && git commit -m "Add [thing]"
```

### Frequency

**No rigid schedule.** Check every few months or when you notice:
- Cluttered agent list
- New workflow patterns emerging
- Frustration with current setup

## Usage Statistics (Built In)

See `~/.claude/agents/USAGE.md` for data-driven tier analysis:
- 🔥 Hot: 10+ uses
- 🌡️ Warm: 5-9 uses
- ❄️ Cool: 2-4 uses
- 🧊 Cold: 0-1 uses

**Last updated:** 2026-03-01

## Base Repositories

See [SOURCES.md](SOURCES.md) for:
- TACHES resources URL & last check date
- Seth Hobson agents URL & fork date
- How to check for updates

## Size Stats

- **Dotfiles config:** ~120KB (19 agents + 3 skills + 2 commands)
- **Local ~/.claude/agents/:** ~440KB (all 86 agents)
- **Session history:** ~499MB (not synced to dotfiles)

**Result:** Portable, version-controlled core toolkit. Local experiments don't pollute dotfiles.

## Philosophy

**"Less but better" (Dieter Rams)**

This isn't about deleting everything - it's about:
- ✓ **Clarity**: Know what you actually use vs. don't
- ✓ **Portability**: Sync essentials to dotfiles, keep extras local
- ✓ **Data-driven**: Based on real usage, not guesses
- ✓ **Intentionality**: Keep what adds value, archive cruft
- ✓ **Visibility**: Track productivity & sentiment to reduce churn

**Not about:**
- ✗ Rigid minimalism
- ✗ Deleting potentially useful tools
- ✗ Fixed schedules or ceremonies
- ✗ Premature optimization

## Success Criteria

- ✓ Minimal footprint: Config ~120KB (down from 5GB project bloat)
- ✓ Meta-prompting enabled: /create-prompt, /run-prompt work end-to-end
- ✓ Hierarchical planning: create-plans skill available
- ✓ Data-driven agents: Based on actual usage stats
- ✓ Portable config: install.sh syncs without touching session data
- ✓ Productivity visibility: claude-stats shows metrics & sentiment
- ✓ Frustration detection: Catches churn, suggests breaks
- ✓ Documentation: Philosophy, components, maintenance clear

---

**Last updated:** 2026-03-01
