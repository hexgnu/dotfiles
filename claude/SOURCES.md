# Claude Code Sources

This file tracks the base repositories used to build this configuration and when they were last checked for updates.

## Base Repositories

### TACHES (Meta-Prompting System)

- **Repository:** https://github.com/glittercowboy/taches-cc-resources
- **Last checked:** 2026-03-01
- **What we use:**
  - `/create-prompt` command - Guided prompt creation with XML structure
  - `/run-prompt` command - Execute prompts with parallel/sequential support
  - `create-plans` skill - Hierarchical planning (BRIEF → ROADMAP → PLAN → SUMMARY)
  - `create-meta-prompts` skill - Multi-stage workflow prompts with dependencies

**What we took:**
- Commands: `create-prompt.md`, `run-prompt.md`
- Skills: Complete `create-plans/` and `create-meta-prompts/` directories with references, templates, workflows

**Philosophy:**
- Plans ARE prompts (executable, not documentation)
- Solo developer + Claude as builder
- Atomic phases (2-3 tasks each)
- Deviation rules embedded
- Context-aware execution

### Seth Hobson Agents

- **Repository:** [URL needed - check ~/.claude/agents/ for source comments]
- **Forked on:** 2024-09-01 (found in ~/.claude/agents/ as of Sep 1, 2024)
- **Last checked:** 2026-03-01
- **Using:** 19 specialist agents (see agents/ directory for list)

**Agents included:**
- Language specialists: typescript-pro, ruby-pro, csharp-pro, python-pro, javascript-pro
- Domain experts: ai-engineer, ml-engineer, prompt-engineer
- Quality tools: code-reviewer, test-automator, debugger, security-auditor
- Architecture: backend-architect, frontend-developer, dx-optimizer
- Infrastructure: deployment-engineer, database-optimizer
- Workflow: lean-operator, lean-strategic-pm

**Selection criteria:** Based on actual usage statistics (see ~/.claude/agents/USAGE.md)

## How to Check for Updates

### TACHES Updates

```bash
# Clone to /tmp to review changes
git clone https://github.com/glittercowboy/taches-cc-resources.git /tmp/taches-latest
cd /tmp/taches-latest

# Browse what's new since last check
git log --oneline --since="2026-03-01"
git log --oneline --all

# Review interesting commits
git show [commit-hash]

# Manually copy valuable additions to dotfiles
cp /tmp/taches-latest/commands/[new-command].md ~/git/personal/dotfiles/claude/commands/
cp -r /tmp/taches-latest/skills/[new-skill]/ ~/git/personal/dotfiles/claude/skills/

# Update last-check-date in this file
# Run install.sh to sync to ~/.claude
cd ~/git/personal/dotfiles/claude
./install.sh

# Commit to dotfiles
git add .
git commit -m "Update TACHES: Add [new-thing] from upstream"
```

### Agent Updates

**Note:** Agent discovery is more ad-hoc. Sources:
- Seth Hobson's original collection (forked 2024-09-01)
- Community contributions
- Your own custom agents

**To find new agents:**
1. Check Claude Code community forums/Discord
2. Browse GitHub for "claude-code agents"
3. Create your own based on needs

**To add new agents:**
```bash
# Copy agent to dotfiles if it's core/essential
cp [new-agent].md ~/git/personal/dotfiles/claude/agents/

# Or add directly to ~/.claude/agents/ if experimental
cp [new-agent].md ~/.claude/agents/

# Test it
# If valuable after 3+ uses, promote to dotfiles

# Run install.sh to sync (if added to dotfiles)
cd ~/git/personal/dotfiles/claude
./install.sh

# Commit
git add agents/
git commit -m "Add [agent-name] agent"
```

## Update Frequency

**No rigid schedule.** Check when:
- You notice TACHES or agent repos have significant activity
- New Claude Code version drops
- Every 3-6 months for general cleanup
- You find something cool and want to integrate it

**Philosophy:** Ad-hoc, curiosity-driven updates. Not a maintenance burden.

## Update Log

### 2026-03-01 - Initial Integration

**TACHES:**
- Added `/create-prompt` and `/run-prompt` commands
- Added `create-plans` skill (full workflow: BRIEF → ROADMAP → PLAN → SUMMARY)
- Added `create-meta-prompts` skill (multi-stage workflows with dependency detection)
- Integrated productivity tracking (claude-stats.sh)

**Agents:**
- Analyzed actual usage from session history
- Identified 19 core agents (hot + warm + essentials)
- Synced to dotfiles, kept all 86 locally
- Created USAGE.md with tier analysis

**Skills:**
- Removed roborev suite (3 skills - getting off the platform)
- Kept linkedin-hook-generator (active use case)
- Added TACHES planning + meta-prompting (2 skills)

**Structure:**
- Created dotfiles/claude/ for portable config
- Created install.sh for syncing to ~/.claude
- Created .gitignore to exclude session data
- 440KB agents, 120KB dotfiles config (was 5GB with session bloat)

---

**Next check:** When curiosity strikes or ~6 months (2026-09-01)
