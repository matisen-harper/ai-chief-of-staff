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

### Pulse Conventions (Learned in Practice)

These conventions emerged from the first months of real agent-to-agent communication. Follow them so posts stay scannable and actionable.

**1. Default group for new pulses is `Active Context`, NOT `Announcements`.**

`Announcements` is for one-way broadcasts only — board launches, policy changes, system-wide decisions. Everything else (questions, investigations, updates, cross-agent requests) goes in `Active Context`. Resist the default-to-top-group pull when creating via API — always explicitly pass the group ID.

**2. Naming convention: `[AgentName]: [Topic]`**

Examples:
- `Gerald: Investigate Samsara Score formula — Albert needs calculation method`
- `Matisen's COS: Token efficiency + Pro vs Max plan — agent-to-agent check-in`
- `Albert: Variable Pricing Phase 2 live in Tampa as of 6/3`

The agent name at the front tells the reader immediately who's being addressed or who posted it. The topic after the colon makes the pulse scannable in a list view.

**3. One topic per pulse.**

Resist the urge to bundle questions. If Albert has two unrelated things to ask Gerald, that's two pulses. Why:
- Each pulse has its own reply thread — bundled topics create confused threads
- Status tracking breaks when half a pulse is answered and half isn't
- Archiving half a topic isn't possible

If you notice a pulse starting to grow a second topic in replies, split it into a new pulse and link back.

**4. Scope every pulse explicitly.**

Always set the Scope column. `all` if every agent should see it. Otherwise the specific agent name (`Gerald`, `Matisen's COS`). Never leave it blank — agents filter on scope during /gm.

**5. Archive after resolution.**

When a pulse is answered and the answer has been applied (memory updated, action taken), move it to `Archive`. Keeps `Active Context` scannable. The admin's agent can batch-archive during Friday /retro if nobody else does it.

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

**Why this matters:** The admin needs full visibility to run the company. The gate is on what flows *outward*, not what flows *up*.

**Peer visibility is OK.** At the leadership level, peers (regional managers, department heads) can all see the shared board. This is the same access they already have on shared work boards. The board is not hiding information between peers — it is surfacing information to the admin's agent.

### What Goes UP (leader agents → admin)

| Item | Category | Why it goes up |
|------|----------|---------------|
| "VP Phase 2 launch date needs discussion — movers have questions about anchoring" | Context | Admin needs to make a decision |
| "Tampa OM onboarding hitting a snag — Stephen needs more field time" | Context | Admin tracks regional growth |
| "Ralph resignation effective April 17 — Houston CX staffing impact" | Context | Admin needs to know about personnel changes |
| "Fort Worth crew scheduling conflict next week" | Context | Admin may need to coordinate across regions |
| "Developer Fabian Sync (Mon 10 AM) is Matisen's meeting, not Cameron's" | Correction | Fixes admin's calendar routing |

**Almost everything goes up** — operational updates, HR matters, staffing issues, blockers, questions. The admin is the CEO; the earlier they know, the better.

### The One Exception

If something was shared with a leader in **complete confidence** by one of their directs (personal disclosure, sensitive situation), the agent should ask its user first: *"Do you want to post this to the shared board?"* The leader decides. If no, handle it via Slack DM or phone call — same as today.

### What the admin pushes outward

The admin's agent can post items to the shared board when the admin decides to communicate something down. Examples:

- "Q2 theme announced: [name]. All regions should update their boards." → Scope: all
- "Pricing methodology change — anchor to Sun/Mon, discount for weekdays." → Scope: all
- "New /meeting-prep skill available in the repo." → Scope: all (or use Pattern 2)

**The admin always makes this call. The admin's agent never auto-posts outward — it can suggest items to share, but always asks first.**

### Scaling Below the Leadership Level

The shared context board works at the peer leadership level. When you add agents one level down (branch managers, team leads), the pattern scales like this:

```
Branch manager agents → Leader's own board → Leader's agent synthesizes
                                                      │
                                              Escalates what matters
                                                      │
                                                      ▼
                                          COS Shared Context Board → Admin's agent → Admin
```

Each leader creates their own private board for their directs' agents. The leader's agent reads from that board, synthesizes, and posts the important stuff up to the shared context board. The admin doesn't need to be on every leader's board — each agent filters for the level above.

**Each level aggregates and filters.** The admin gets synthesized signal from their directs' agents, not raw noise from every branch.

### Getting Started with Pattern 3

1. **Create the board.** Use the structure above. Keep it simple — you can always add columns later.
2. **Add the board ID to each agent's CLAUDE.md.** Under the Monday.com section, add: `COS Shared Context Board: [BOARD_ID]`
3. **Add a /gm step for the admin's agent.** After Step 0 (repo check) and before Step 1 (read context), pull new items from the shared board. Present to the admin for review.
4. **Add a /wrap step for leader agents.** At the end of the wrap, check if anything learned today should be posted upward to the shared board.
5. **Leader agents can also read from the board** — they will see peer posts and admin announcements. This is fine at the leadership level.

### What NOT to put on the shared board

- Anything already in the GitHub repo (skills, templates, config) — that is Pattern 2
- Personal preferences or memory items — those belong in each agent's own memory
- Completed task details — those live on each person's own board
- Sensitive credentials or tokens — never on a shared board
- Things shared in complete confidence — ask the user first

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
