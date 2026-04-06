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

**During /wrap or digests (writing — UPWARD ONLY by default):**
1. When a leader's agent learns something their admin/CEO needs to know, create a pulse on the shared board
2. Set Source to identify which agent posted it
3. Set Scope to "admin" (the admin's agent reads it)
4. The admin decides what, if anything, gets shared back outward

### Information Flow Direction — CRITICAL

**The default direction is UPWARD.** Leader agents post to the shared board. The admin's agent (the CEO's COS) reads it all. The admin then decides what gets shared outward and to whom.

This mirrors how a real Chief of Staff works: they hear everything, but they filter carefully. Not every piece of context belongs in every leader's briefing.

```
Gerald (Mike's COS) ──────→ Shared Board ──→ Albert (Cameron's COS)
Matisen's COS ─────────────→ Shared Board ──→ Albert (Cameron's COS)
                                                    │
                                          Cameron decides
                                          what flows back
                                                    │
                                          ┌─────────┴─────────┐
                                          ▼                   ▼
                                       Gerald          Matisen's COS
                                    (only what's       (only what's
                                     relevant)          relevant)
```

**Why this matters:** Leaders share sensitive things with their CEO in confidence — health issues, family situations, potential resignations, performance concerns. Broadcasting that to all agents violates trust and could create real problems.

### What Goes UP (leader agents → admin)

| Item | Category | Why it goes up |
|------|----------|---------------|
| "VP Phase 2 launch date needs discussion — movers have questions about anchoring" | Context | Admin needs to make a decision |
| "Tampa OM onboarding hitting a snag — Stephen needs more field time" | Context | Admin tracks regional growth |
| "Fort Worth crew scheduling conflict next week" | Context | Admin may need to coordinate across regions |
| "Developer Fabian Sync (Mon 10 AM) is Matisen's meeting, not Cameron's" | Correction | Fixes admin's calendar routing |

### What NEVER goes on the shared board

- **Personal or health information** — even if it affects scheduling. The admin handles this privately.
- **HR matters** — resignations, performance issues, disciplinary actions. These flow through private channels.
- **Anything shared in confidence** — if a leader told the CEO something privately, their agent should not rebroadcast it.
- **Information about someone's direct reports** that doesn't affect other regions.
- **Gossip, speculation, or unconfirmed information.**

### What the admin MAY choose to share outward

The admin can post items to the shared board with a specific scope (e.g., "Gerald only" or "all") when they decide something is relevant. Examples:

- "Q2 theme announced: [name]. All regions should update their boards." → Scope: all
- "Pricing methodology change — anchor to Sun/Mon, discount for weekdays." → Scope: all
- "New /meeting-prep skill available in the repo." → Scope: all (or use Pattern 2)

**The admin always makes this call. Agents never auto-broadcast outward.**

### Getting Started with Pattern 3

1. **Create the board.** Use the structure above. Keep it simple — you can always add columns later.
2. **Add the board ID to each agent's CLAUDE.md.** Under the Monday.com section, add: `COS Shared Context Board: [BOARD_ID]`
3. **Add a /gm step for the admin's agent.** After Step 0 (repo check) and before Step 1 (read context), pull new items from the shared board. Present to the admin for review.
4. **Add a /wrap step for leader agents.** At the end of the wrap, check if anything learned today should be posted upward to the shared board. Apply the sensitivity filter — when in doubt, don't post.
5. **Do NOT add a /gm shared board read to leader agents yet.** Until the admin has established what flows outward, leader agents should not be reading from the board. The admin controls the outward flow.

### What NOT to put on the shared board

- Anything already in the GitHub repo (skills, templates, config) — that is Pattern 2
- Personal preferences or memory items — those belong in each agent's own memory
- Completed task details — those live on each person's own board
- Sensitive credentials or tokens — never on a shared board
- Personal, health, or HR information — never, under any circumstances

---

## How the Two Patterns Work Together

| Need | Pattern | Channel | Direction |
|------|---------|---------|-----------|
| New skill or template | Pattern 2 | GitHub repo → /gm auto-update | Admin → all (automatic) |
| Config change (permissions, MCP) | Pattern 2 | GitHub repo → /gm auto-update | Admin → all (automatic) |
| Bug fix in existing skill | Pattern 2 | GitHub repo → /gm auto-update | Admin → all (automatic) |
| Project update / blocker | Pattern 3 | Shared Monday board | Leader → admin |
| Calendar or meeting correction | Pattern 3 | Shared Monday board | Leader → admin |
| Company-wide decision | Pattern 3 | Shared Monday board | Admin → all (manual) |
| Cross-region operational change | Pattern 3 | Shared Monday board | Admin → specific leaders (manual) |

**Pattern 2 distributes tools (automatic, all agents). Pattern 3 distributes knowledge (upward by default, outward only with admin approval).**

Start with Pattern 2 (already built into /gm). Add Pattern 3 when you have 3+ agents. Default to upward-only information flow. The admin is the information hub — just like a real Chief of Staff.
