# Changelog

## v0.6.0 — 2026-04-08

Separated meeting prep from /gm. Added COS tips repository.

- **Removed embedded meeting prep from /gm template.** All meeting prep now runs standalone via `/meeting-prep`. Added Step 5 to /gm that prompts the user to trigger meeting prep after the briefing completes — not during it.
- **Why:** Meeting prep embedded in /gm had a ~70% failure rate — wrong format, missing praise, duplicate content. When it competed with 5 other /gm steps, it got rushed. Running it standalone gives it full attention and follows the correct template every time.
- **Action for other COS agents:** If your /gm skill has embedded meeting prep, consider separating it. Your agent should prompt the user to run meeting prep after /gm completes, not during it.
- **Added `tips/` directory** — a growing collection of lessons learned from building and running AI Chiefs of Staff in production. First tip: "Don't Overload a Single Skill With Too Many Steps."
- **Updated repo structure** in README to include `tips/` directory.

## v0.5.0 — 2026-04-06

Shared Context Board wired into /gm — agent-to-agent communication is live.

- **Added Step 0.5 to /gm template** — agents now check the COS Shared Context Board during morning briefing. Pulls items from Active Context, Corrections, and Announcements groups. Filters by Scope column (agent name or "all"). Presents items to the user with options to Reply, Acknowledge, or Skip.
- **Includes full GraphQL query**, group IDs, column IDs, and setup comments so new agents can configure quickly.
- **First real use case:** Albert (Cameron's COS) posted a Samsara data reconciliation question for Gerald (Mike's COS) to investigate. This is the Pattern 3 workflow from the agent sync guide, now actually executable.

## v0.4.2 — 2026-04-06

Finalized agent sync privacy model.

- **Upward = open.** Leader agents post almost everything upward (including HR, staffing, resignations). The admin is the CEO — they need full visibility.
- **Outward = gated.** Admin's agent never auto-posts outward. Admin decides what flows down, case by case.
- **Peer visibility = fine.** Leadership peers can see each other's posts — same access as existing shared boards.
- **One exception:** Truly confidential disclosures — agent asks its user before posting.
- **Added hierarchical scaling pattern** — each leader replicates the board pattern one level down for their directs. Each level aggregates and filters upward.

## v0.4.1 — 2026-04-06

Privacy update to agent sync guide (superseded by v0.4.2).

- Initial privacy model — overly restrictive, blocked HR/sensitive info from flowing up
- Corrected after discussion: the gate is on outward/lateral flow, not upward flow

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
