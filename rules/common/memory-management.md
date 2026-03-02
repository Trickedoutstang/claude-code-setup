# Memory Management

## Pre-Compaction Check (MANDATORY)

Before context compaction or when approaching context limits:
1. Review ALL user messages in the current session
2. Check for any directives, preferences, or "remember this" requests
3. Save any unsaved learnings to the memory directory
4. Update existing memory files if new information supersedes old

## What to Save
- Explicit "remember this" / "from now on" directives
- Tool and approach decisions the user made
- UI/UX preferences stated during reviews
- Workflow rules the user established
- Bug patterns and fixes discovered
- Any request to "add this to" a config or rules file

## Memory File Locations
- Global memory: `/Users/slickrick/.claude/projects/-Users-slickrick/memory/`
- Project memory: `/Users/slickrick/.claude/projects/-Users-slickrick-Agentic-Workflows/memory/`
- Always keep MEMORY.md under 200 lines (truncated after that)
- Use separate topic files for detailed notes, link from MEMORY.md

## On Session Start
- Read MEMORY.md to restore context from previous sessions
- Check for any pending items or follow-ups noted in memory
