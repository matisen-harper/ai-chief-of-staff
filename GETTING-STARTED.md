# Getting Started: Your AI Chief of Staff

This is the setup sequence from zero to running your first `/gm` morning briefing. Budget about 90 minutes total. You can spread it across a couple of sessions if you need to.

The payoff: a Claude Code instance that knows your role, your people, your projects, and your communication style -- and shows up every morning with a briefing tailored to your actual day.

---

## Prerequisites

Before you start, make sure you have:

- **Claude Code installed.** Desktop app (Mac or Windows) or CLI. Desktop app is recommended for non-technical users -- no terminal required.
- **A Claude subscription.** Claude Pro ($20/mo) or Claude Max ($100/mo).
- **A GitHub account.** Free account at github.com. This is how your skills and workspace are stored, backed up, and synced. Install **GitHub Desktop** (desktop.github.com) if you prefer a GUI over the command line.
- **A project management tool.** This system was built around Monday.com, but the patterns translate to Asana, ClickUp, Notion, or whatever you use. You will need API access to your tool.
- **About 90 minutes** for the full setup. The intake interview is the biggest chunk (45-60 min).
- **Optional but recommended:** An AI note-taker like Plaud, Otter, or Granola. Feeding meeting transcripts to your Chief of Staff for digestion is one of the highest-value use cases.

---

## Step 0: Workspace Setup (Cameron/admin does this before onboarding)

This step happens BEFORE the onboardee starts. The person running onboarding (Cameron or whoever manages the COS network) creates the infrastructure.

1. **Create a private workspace repo** on GitHub: `cos-[ai-name]` (e.g., `cos-clark`, `cos-gerald`). This is where the onboardee's AI will work -- their CLAUDE.md, memory files, and project deliverables all live here.

2. **Grant the onboardee push access** using their GitHub username.

3. **Pre-build config files** (for non-technical / Tier B onboardees):
   - `.mcp.json` with API tokens **inlined as literal values** (not `${VARIABLE}` references -- the desktop app doesn't source shell config files, so env var interpolation breaks). Include **all 5 servers**: Monday, Calendar, Slack, Gmail, Drive. Don't leave any out -- missing connections become onboarding gaps that are harder to fix after the fact.
   - `gcp-oauth.keys.json` -- the Google Cloud OAuth credentials file. This is the same file for everyone in the organization. Place it in the onboardee's workspace package with instructions to copy to `~/.gmail-mcp/` (Mac) or `C:\Users\USERNAME\.gmail-mcp\` (Windows). See `04-guides/mcp-setup.md` Section 4 for the full Gmail OAuth walkthrough including terminal instructions for Mac and Windows.
   - Starter CLAUDE.md with role, board IDs, meetings, projects pre-populated
   - Board-reference skill with the onboardee's Monday board structure
   - Seeded memory files (calendar routing, Monday reply rules, etc.)

4. **Send the pre-session prep doc** (`PRE-SESSION-PREP.md`) to the onboardee 1-2 days before the session. Use the Tier A or Tier B version based on technical level.

See `04-guides/world-model.md` for the full architecture -- how workspace repos connect to the template repo, how information flows between agents, and how the COS network scales.

---

## Step 1: Pre-work -- Pull Your Existing AI Context (15 min)

**File:** `01-prework/pull-your-context.md`

Most people have already spent hours describing their role, preferences, and projects to ChatGPT, Claude, or Gemini. That context is gold. Don't redo that work.

Before the intake interview, export your existing AI conversations. Open `01-prework/pull-your-context.md` for specific instructions on what to export and how. If you've never used AI before, skip this step -- the intake interview covers everything from scratch.

**For Tier B (non-technical) users:** The pre-session prep doc has exact copy-paste prompts for extracting context from Claude Chat, ChatGPT, and Gemini. Save all outputs to a folder on your Desktop (e.g., `claude-chat-export`). Your AI will read them during the intake.

---

## Step 2: Set Up Your Workspace (10 min)

1. **Accept the GitHub invitation** for your workspace repo (check email or github.com notifications).

2. **Clone your workspace repo:**
   - GitHub Desktop: File → Clone Repository → paste the URL (e.g., `https://github.com/einsteinadmin/cos-clark`) → pick a folder on your computer
   - **Avoid cloud-synced folders** (OneDrive, iCloud Drive, Dropbox) -- sync conflicts with `.mcp.json` and CLAUDE.md are a known headache
   - CLI: `git clone https://github.com/einsteinadmin/cos-clark.git`

3. **Clone the template repo inside your workspace:**
   - GitHub Desktop: File → Clone Repository → `https://github.com/einsteinadmin/ai-chief-of-staff` → save inside your workspace folder
   - CLI: `cd cos-clark && git clone https://github.com/einsteinadmin/ai-chief-of-staff.git`

4. **Drop your `.mcp.json` into the workspace root** (the same folder as your CLAUDE.md). If Cameron pre-built one for you, use that. If not, copy `ai-chief-of-staff/03-templates/mcp.json.template` and fill in your tokens.

   **Desktop app users:** Tokens MUST be literal values in the file, not `${VARIABLE}` references. The desktop app does not read shell config files (`.zshrc`, `.bashrc`), so environment variable interpolation silently fails.

Your workspace should now look like this:
```
cos-clark/
  CLAUDE.md                    ← your AI's operating manual
  .mcp.json                    ← API tokens (gitignored, never committed)
  ai-chief-of-staff/           ← template repo (read-only reference)
```

5. **Open Claude Code** and point it at your workspace folder (the `cos-clark` folder, NOT the `ai-chief-of-staff` subfolder).

---

## Step 3: Connect MCP Servers (15-30 min)

**File:** `04-guides/mcp-setup.md`

MCP must be working BEFORE you run the intake interview or install commands, because commands need board IDs that you'll discover by querying your project management tool via MCP.

### Recommended order

| Priority | Server | What it enables |
|----------|--------|-----------------|
| 1 | **Monday.com** (or your PM tool) | `/gm` morning briefing, `/wrap` end-of-day, pulse creation, notification triage. This is the backbone. |
| 2 | **Google Calendar** | Meeting awareness, schedule context, time-based task decisions. |
| 3 | **Slack** | Notification triage, drafted replies, channel monitoring. |
| 4 | **Gmail** | Email triage, draft replies, inbox management. |
| 5 | **Google Drive** | Document access, sharing files, reading shared folders. |

Connect at least Monday.com before proceeding. The rest can be added during or after the intake. The guide in `04-guides/mcp-setup.md` walks through each server step by step.

**Verify each connection works** before moving on:
- Monday: test query (pull your primary board)
- Calendar: test query (get current time)
- Any errors here are easier to fix now than mid-intake

---

## Step 4: Set Up Permissions (2 min)

**File:** `04-guides/permissions-setup.md`

By default, Claude Code asks permission before every single action. This is safe but exhausting -- you will click "Allow" hundreds of times without this step.

Create `settings.local.json` in your workspace's `.claude/` folder using the template from the guide. This pre-approves categories of actions (reading files, querying Monday, checking calendar) so your Chief of Staff can work without constant interruption.

**Do this before your first `/gm`.** Otherwise the briefing will stop every 10 seconds to ask permission.

---

## Step 5: Run the Intake Interview (45-60 min)

**File:** `02-intake/intake-interview.md`

This is the core of the setup. Claude interviews you conversationally and builds your CLAUDE.md.

### Setup

1. Copy the intake interview into your commands:
   ```
   cp ai-chief-of-staff/02-intake/intake-interview.md ~/.claude/commands/intake.md
   ```

2. Run it:
   ```
   /intake
   ```

### What happens during the interview

**Phase 0: Context Gathering** -- Your AI asks for any existing context from other AI tools. If you did the pre-work (Step 1), paste it in or point to the folder. If you didn't, your AI will walk you through extracting it now -- with exact prompts for each tool.

**Phase 1: About You** -- Your role, your company, your direct reports, how you communicate, what you hate in AI writing. This is where personality gets baked in.

**Phase 2: Goals and Projects** -- Your quarterly goals, active projects, key deadlines, who owns what.

**Phase 3: Self-Improvement Seed** -- What has AI gotten right for you? What does it consistently get wrong? These become your first memory entries.

**Phase 4: Assembly** -- Claude builds your CLAUDE.md, installs your commands (`/gm`, `/wrap`, `/save`) and skills (digest, meeting-prep, people, board-reference) by reading the templates and substituting your actual board IDs, and sets up your memory directory.

At the end of this step, you will have a working CLAUDE.md, installed commands, and installed skills. Read through the CLAUDE.md. Edit anything that feels off. This file is yours.

---

## Step 6: Run Your First /gm

This is the moment it all comes together.

1. Type `/gm` in Claude Code.

2. Claude will check the date, pull your calendar, read your board state, check notifications, and give you a briefing.

3. **The first few briefings will have mistakes.** Wrong priorities, missing context, names it doesn't recognize. That is normal.

4. **Correct what is wrong.** Say things like:
   - *"That meeting is Paul's, not mine."*
   - *"Brian's name is spelled Herzig, not Herzog."*
   - *"Don't flag Slack notifications from that channel -- it's noise."*

   These corrections get stored in memory and won't need to be repeated.

5. **During your first week, your AI will append an onboarding checklist to every `/gm`** -- tracking which setup steps are complete and which still need attention. Once everything is checked off, the checklist disappears.

This is Day 1 of your AI Chief of Staff.

---

## Step 7: Build Trust Over Time

**Files:** `04-guides/trust-building.md` and `04-guides/first-thirty-days.md`

All commands and skills are available from day one. The weekly milestones in `first-thirty-days.md` are about building habits, not unlocking features:

- **Week 1:** Run `/gm` every morning, `/wrap` every evening. Correct every mistake. Try `/digest` after a meeting and `/meeting-prep` before one.
- **Week 2:** Full daily loop established. Claude is drafting pulse updates. Your memory system has 5-10 corrections.
- **Week 3:** All MCP servers connected. Claude is creating pulses with your approval. `/digest` after every meeting is becoming automatic.
- **Week 4:** Full rhythm. Claude is catching patterns and making proactive suggestions. Consider custom skills for your recurring workflows.

**The long CLAUDE.md is a feature, not a bug.** It might grow to 300+ lines. Every line is context that makes tomorrow's briefing smarter than today's.

---

## Step 8: Understand the Network

**File:** `04-guides/world-model.md`

Your AI Chief of Staff doesn't operate in isolation. It's part of a network:

- **Your workspace repo** (`cos-[your-ai-name]`) is where your AI works. It's private -- only you and the network admin can see it.
- **The template repo** (`ai-chief-of-staff`) is where shared skills and commands live. You pull updates from it. If you build something worth sharing, you submit a PR back.
- **The Shared Context Board** (Monday.com) is how agents communicate with each other. Your AI checks it every morning during `/gm`.

Read `04-guides/world-model.md` for the full architecture, information flow patterns, security rules, and how the network scales.

---

## For Teams: Scaling Beyond Yourself

**File:** `04-guides/tiered-access.md`

Once you've proven the system works for you -- give it 2-4 weeks -- you can start onboarding team members. The intake interview works for anyone. The difference is scope and the pre-session prep approach:

- **Tier A (technical):** Can handle shorthand instructions, comfortable with terminal/GitHub.
- **Tier B (non-technical):** Needs exact copy-paste prompts, GitHub Desktop, desktop app, pre-built config files.

See `04-guides/tiered-access.md` for the full framework and rollout plan. See `PRE-SESSION-PREP.md` (in the onboarding package) for the Tier A and Tier B pre-session messages.

---

## Quick Reference

| Step | Time | What you get |
|------|------|--------------|
| Workspace setup | 10 min | Private repo cloned, template repo inside, `.mcp.json` placed |
| MCP setup | 15-30 min | Claude connected to your tools |
| Permissions | 2 min | No more "Allow" prompts for routine actions |
| Pre-work + Intake | 60-75 min | Working CLAUDE.md + commands + skills + memory |
| First `/gm` | 5 min | Your first AI-powered morning briefing |
| Trust building | Ongoing | A system that gets smarter every day |

---

## Stuck?

- **Claude Code doesn't recognize my commands:** Make sure the `.md` files are in `~/.claude/commands/` (not a subdirectory).
- **MCP server won't connect:** Check that your API token is inlined in `.mcp.json` (not using `${VARIABLE}`). Restart the desktop app after adding new MCP configs.
- **`/save` or `/wrap` can't push to git:** Make sure you're working in your workspace repo (`cos-[name]`), not directly in the template repo (`ai-chief-of-staff`).
- **The briefing pulls wrong data:** Normal in Week 1. Correct it in conversation and Claude will remember.
- **I want to change my CLAUDE.md structure:** Go for it. The file is yours to edit however you want.

If something is genuinely broken, open an issue on the repo or ask on the Shared Context Board. If something is just not quite right, tell Claude -- that is literally how the system improves.
