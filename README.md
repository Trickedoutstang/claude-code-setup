# Claude Code Setup Kit

Pre-configured Claude Code environment with agents, skills, rules, hooks, and settings.

## Prerequisites

1. **Claude account** — Pro ($20/mo) minimum, Max ($100/mo) recommended
2. **Node.js 18+** — `brew install node` or download from nodejs.org
3. **Install Claude Code:**
   ```bash
   npm install -g @anthropic-ai/claude-code
   ```

## Install This Setup

```bash
# 1. Clone this repo
git clone https://github.com/YOUR_USERNAME/claude-code-setup.git
cd claude-code-setup

# 2. Run the install script
bash install.sh
```

That's it. Start Claude Code in any project folder:
```bash
cd your-project
claude
```

## What's Included

### Global Rules (`~/.claude/rules/common/`)
Rules that Claude follows in every project automatically.

| Rule | What it does |
|------|-------------|
| **coding-style** | Immutability, small files (200-400 lines), functions <50 lines |
| **git-workflow** | Conventional commits (feat/fix/refactor), PR best practices |
| **development-workflow** | Plan → TDD → Code Review → Commit pipeline |
| **testing** | TDD mandatory, 80% minimum coverage |
| **agents** | Auto-use agents (code-reviewer after writing, planner for features) |
| **security** | Mandatory pre-commit security checklist |
| **performance** | Model selection strategy (Haiku/Sonnet/Opus), context management |
| **patterns** | Repository pattern, API response format, skeleton project search |
| **hooks** | TodoWrite for task tracking, validation hooks |

### Agents (14)
Specialized sub-processes Claude spawns for specific tasks:
planner, architect, tdd-guide, code-reviewer, security-reviewer, build-error-resolver, e2e-runner, refactor-cleaner, doc-updater, go-reviewer, go-build-resolver, python-reviewer, database-reviewer

### Skills (56)
On-demand recipes invoked with `/skill-name` commands.

### Commands (35)
Shortcut commands like `/multi-plan`, `/multi-execute`.

### Hooks, Scripts, Contexts
- **Hooks:** Auto-run checks (console.log warnings, compact reminders)
- **Scripts:** Hook implementations and CI validators
- **Contexts:** Mode switches — `/context dev`, `/context review`, `/context research`

### Settings
- `bypassPermissions` — Claude acts without asking permission (faster workflow)
- Agent Teams enabled — Claude can spawn coordinated sub-agents

## Customization

### Change permission mode
Edit `~/.claude/settings.json`:
```json
{
  "permissions": {
    "defaultMode": "default"
  }
}
```
Options: `"bypassPermissions"` (fast, no prompts) or `"default"` (asks before actions)

### Add project-specific context
Create a `CLAUDE.md` in your project root with project-specific instructions.

## Credits
- Tooling from [everything-claude-code](https://github.com/affaan-m/everything-claude-code)
- Rules curated by SlickRick
