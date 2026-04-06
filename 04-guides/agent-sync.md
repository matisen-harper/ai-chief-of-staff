# Agent Sync: How Multiple AI Chiefs of Staff Stay Coordinated

When you have 2+ people running AI Chiefs of Staff, the agents need a way to stay in sync. Updates from the admin (new skills, config changes) need to reach everyone. Context that one agent learns (meeting outcomes, project changes, corrections) needs to be available to others.

This guide covers two patterns. Start with Pattern 2. Add Pattern 3 when you have 3+ agents running.

---

## Pattern 2: Repo-Based Updates (Code & Config)

**What it solves:** The admin pushes new skills, templates, or config to the GitHub repo. Other agents automatically detect the update and offer to install it.

**How it works:**

1. The admin pushes changes to the shared repo (e.g., `einsteinadmin/ai-chief-of-staff`)
2. Each agent's `/gm` command includes a Step 0 that checks for new commits
3. If new commits are found, the agent reads the CHANGELOG and presents new features
4. The user approves which updates to pull in
5. The agent fetches and applies the files locally

**Already set up:** The `/gm` template includes Step 0 (auto-update check). Each agent needs a watermark file at `_shared/cos-update-watermark.md` to track the last seen commit.

**Watermark file format:**
```markdown
# COS Update Watermark
- last_commit_sha: abc1234
- last_checked: 2026-04-06
```

**What Pattern 2 carries well:**
- New slash commands and skills
- Permission template updates
- Guide and documentation updates
- Board reference changes (column IDs, group IDs)
- Bug fixes in existing skills

**What Pattern 2 cannot carry:**
- Live operational context ("Variable Pricing Phase 2 pushed to June")
- Cross-team decisions made in one person's meeting
- Corrections that one agent learns ("Fabian's sync is Matisen's, not Mike's")

That is what Pattern 3 is for.

---

## Pattern 3: Shared Context Board (Live Knowledge)

**What it solves:** Agents learn things during meetings, digests, and daily work that other agents need. Without a shared channel, each agent operates in a silo — and the humans have to manually relay context between their AIs.

**How it works:**

A dedicated Monday.com board acts as the "agent bulletin board." All agents can read from it during their `/gm`. The admin's agent (or any agent) can write to it when context changes.

### Board Setup

Create a Monday.com board called **"COS Shared Context"** (or similar). Structure:

| Group | Purpose |
|-------|---------|
| **Active Context** | Live facts that all agents should know. Pulses stay here until resolved or outdated. |
| **Corrections** | Things one agent learned that all agents need ("this meeting is Paul's, not Cameron's"). Agents check this during /gm and apply to their own memory. |
| **Announcements** | One-way broadcasts from the admin. New initiatives, policy changes, strategic decisions. |
| **Archive** | Processed items. Move here after all agents have acknowledged. |

**Columns:**

| Column | Type | Purpose |
|--------|------|---------|
| Name | Text | The context item (clear, specific) |
| Source | Text | Who/what generated this (e.g., "Albert — Wednesday huddle digest") |
| Date | Date | When this was posted |
| Status | Status | New / Acknowledged / Applied / Archived |
| Scope | Text | Who needs to see this: "all", "Gerald", "Matisen's COS", etc. |
| Category | Status | Context / Correction / Announcement / Decision |

### How Agents Use It

**During /gm (reading):**
1. Pull items from Active Context, Corrections, and Announcements where Status = "New"
2. Filter to items where Scope includes this agent (or "all")
3. Present to the user: "3 new items on the COS Shared Context board since your last check"
4. After the user acknowledges, mark Status = "Acknowledged" (or "Applied" if the agent updated its own memory/config)

**During /wrap or digests (writing):**
1. When the agent learns something cross-cutting (affects other teams/agents), create a pulse on the shared board
2. Set Source to identify which agent posted it
3. Set Scope to who needs it

### Examples of What Goes on the Shared Board

| Item | Category | Scope | Why it matters |
|------|----------|-------|----------------|
| "Variable Pricing Phase 2 pushed to June — Paul decision in Monday huddle" | Context | All | Every agent's project status needs updating |
| "Developer Fabian Sync (Mon 10 AM) is Matisen's meeting, not Mike's" | Correction | Gerald | Gerald might flag it as Mike's without this |
| "New /meeting-prep skill available — pull from GitHub repo v0.5.0" | Announcement | All | Supplements Pattern 2 with human-readable context |
| "Amanda Ware's daughter Harlowe surgery Friday 4/10 — be gentle" | Context | All | Every agent interacting with Amanda should know |
| "Ralph resignation effective April 17 — Houston CX staffing impact" | Context | All | Affects scheduling, hiring, and CX capacity |

### Getting Started with Pattern 3

1. **Create the board.** Use the structure above. Keep it simple — you can always add columns later.
2. **Add the board ID to each agent's CLAUDE.md.** Under the Monday.com section, add: `COS Shared Context Board: [BOARD_ID]`
3. **Add a /gm step.** After Step 0 (repo check) and before Step 1 (read context), add a step that pulls new items from the shared board.
4. **Add a /wrap step.** At the end of the wrap, check if anything learned today should be posted to the shared board.

### What NOT to put on the shared board

- Anything already in the GitHub repo (skills, templates, config) — that is Pattern 2
- Personal preferences or memory items — those belong in each agent's own memory
- Completed task details — those live on each person's own board
- Sensitive credentials or tokens — never on a shared board

---

## How the Two Patterns Work Together

| Need | Pattern | Channel |
|------|---------|---------|
| New skill or template | Pattern 2 | GitHub repo → /gm auto-update |
| Config change (permissions, MCP) | Pattern 2 | GitHub repo → /gm auto-update |
| Bug fix in existing skill | Pattern 2 | GitHub repo → /gm auto-update |
| Operational context change | Pattern 3 | Shared Monday board |
| Cross-team correction | Pattern 3 | Shared Monday board |
| Strategic decision | Pattern 3 | Shared Monday board |
| Meeting outcome that affects others | Pattern 3 | Shared Monday board |

**Pattern 2 distributes tools. Pattern 3 distributes knowledge.**

Start with Pattern 2 (already built into /gm). Add Pattern 3 when you have 3+ agents and find yourself manually relaying context between them.
