# Changelog

## v0.6.3 — 2026-04-10

Renamed `/save-point` to `/save`. Credit to Mike Vandenbroader for the original idea.

- **Renamed command:** `03-templates/commands/save-point.md.template` → `03-templates/commands/save.md.template`. All internal references updated.
- **Why:** Mike Vandenbroader (DFW/Tampa Regional Manager) had originally proposed this command in the cam-ai-chief-of-staff Slack channel the week of April 1, 2026, calling it `/save`. Cameron had tagged it for scout research and forgotten about it. Six days later, Cameron independently hit the problem Mike had described and built the same command, naming it `/save-point`. When we realized Mike had proposed it first, we renamed to match his original naming and credited him in both the template header and this CHANGELOG entry.
- **First COS skill where idea credit goes to a non-admin user.** The network is now demonstrably generating value from contributors other than Cameron. This is the pattern we want to see repeated as Mike, Matisen's COS, Paul, and Amanda start contributing.
- **Meta-lesson for the repo:** When users drop ideas in channels and we tag them "save for /scout," those ideas need a real persistent home (a pulse, a backlog file, something) — not just a verbal tag that depends on future-me remembering. Otherwise we rebuild the same thing later with a different name and lose the attribution. This is being captured as a follow-up for future tightening.

## v0.6.2 — 2026-04-10

Governance: branch protection, validation script, PR template.

After a version collision surfaced a gap in how changes reach the shared repo (v0.6.0 got used twice — once by Wednesday-Cameron and once by Friday-Cameron working in completely different contexts), we added real safeguards before the COS network scales to multiple contributors.

- **Branch protection enabled on `main`** — direct push is now blocked. All changes must go through a pull request. Required approvals start at 0 (just enforces the PR workflow) and will be bumped to 1 when external contributors start pushing.
- **`scripts/validate-template.sh`** — Pre-push validation script that scans proposed templates for Einstein-specific strings, personal names, known board/channel IDs, and obvious secret patterns (API keys, Slack tokens, AWS credentials, JWTs, GitHub PATs). Returns exit 1 on any flag so it can gate CI later.
- **`.github/pull_request_template.md`** — Every PR now has to answer: what problem does this solve, why is it universal, what got generalized, what could break. Plus a validation checklist and a deployment impact marker (breaking / noticeable / transparent).
- **Secret scanning confirmed enabled** — GitHub's built-in secret scanning runs automatically on this public repo. Catches anything the manual validator misses.

This is the first iteration of COS repo governance. When Gerald, Matisen's COS, or Paul's COS start actively contributing, bump required PR approvals from 0 to 1 so someone other than the author has to look at every change.

## v0.6.1 — 2026-04-10

New command for mid-session handoff + refined agent sync conventions.

- **Added `/save-point` command template** (`03-templates/commands/save-point.md.template`). Lightweight mid-session context handoff — summarizes the session, updates CLAUDE.md Pick Up Here, pushes to git. Use when switching topics, when context window feels heavy, or when you want to close a long session without running full /wrap. Built to solve the desktop-app-has-no-context-meter problem. Minimal setup required.
- **Agent sync guide updated** (`04-guides/agent-sync.md`) with pulse conventions learned from live use:
  - Default group for new pulses is `Active Context` (NOT `Announcements` — easy mistake when creating via API, since announcements is often the top group and becomes the default).
  - Naming convention: `[AgentName]: [Topic]` — makes pulses scannable in list view.
  - One topic per pulse — don't bundle questions. Each pulse gets its own reply thread.
  - Always set the Scope column explicitly.
  - Archive after resolution to keep Active Context scannable.
- **First real peer-to-peer agent-to-agent use case:** Albert (Cameron's COS) posted token-efficiency check-in pulses to Matisen's COS and Gerald (Mike's COS) asking them to compare notes on what's burning tokens in their heavier-than-average setups. Responses will inform a future token-efficiency playbook.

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
