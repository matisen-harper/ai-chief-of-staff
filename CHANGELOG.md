# Changelog

## v0.4.1 — 2026-04-06

Critical privacy update to agent sync guide.

- **Rewrote Pattern 3 information flow** — default direction is now UPWARD only (leader agents → admin). The admin (CEO's COS) reads everything and decides what gets shared outward. Agents never auto-broadcast sensitive context.
- **Added sensitivity filter** — personal/health info, HR matters, and anything shared in confidence NEVER goes on the shared board
- **Added flow diagram** showing the hub-and-spoke model with admin as the decision point
- **Revised examples** — removed examples that violated the privacy model, replaced with appropriate upward-flow examples

## v0.4.0 — 2026-04-06

Auto-update check and agent sync foundation.

- **Added /gm auto-update check** (Step 0 in `03-templates/commands/gm.md.template`) — agents now check the COS repo for new commits during morning briefing. New skills, templates, and config updates surface automatically: "Cameron pushed v0.4.0 — want me to pull it in?"
- **Added agent sync guide** (`04-guides/agent-sync.md`) — Pattern 2 (repo-based updates) and Pattern 3 (shared context board) for multi-agent coordination. Includes board setup instructions and /gm integration

## v0.3.0 — 2026-04-06

Permissions setup and quality-of-life improvements.

- **Added permissions setup guide** (`04-guides/permissions-setup.md`) — stops the "click Allow 400 times" problem. Starter template, rule-by-rule explanation, role customization examples, zero-prompt mode option, and security notes
- **Updated Getting Started** — permissions setup is now Step 3 (before MCP setup). Steps renumbered. Quick reference table updated
- Updated permissions template with full tool coverage: added `Edit`, `Write`, `Glob`, `mcp__playwright__*` to match production config

## v0.2.0 — 2026-04-01

New skill template and operational guide.

- Added meeting-prep skill template (`03-templates/skills/meeting-prep/SKILL.md.template`) — universal meeting prep framework with standardized output format, meeting type definitions (huddle, sync, 1:1, O3, vendor), praise surfacing rules, and placeholder markers for customization
- Added memory patterns guide (`04-guides/memory-patterns.md`) — practical lessons learned from 40+ sessions: Monday.com API gotchas (checklist HTML, UTC times, mentionsList, move_item_to_group), meeting workflow patterns, daily workflow patterns (/gm and /wrap), content rules, Google Drive conventions, and how to build your own memory system

## v0.1.0 — 2026-03-23

Initial release.

- Repo structure with 5 sections: pre-work, intake, templates, guides, examples
- Intake interview slash command (`/intake`) with 4-phase conversational flow
- "Bring Your Own Context" pre-work guide for leveraging existing AI conversations
- Templates: CLAUDE.md, /gm, /wrap, MCP config, 3 skills (people, board-reference, digest), memory index
- Guides: MCP setup, Monday.com workflow methodology, trust-building progression, tiered access model, first 30 days
- Examples: Cameron Brown's real /gm, /wrap, workspace CLAUDE.md, and filled questionnaire
- Built by Cameron Brown (Einstein Moving Company) and Albert (AI Chief of Staff)
