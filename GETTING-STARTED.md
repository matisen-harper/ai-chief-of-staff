# Getting Started: Your AI Chief of Staff

This is the setup sequence from zero to running your first `/gm` morning briefing. Budget about 90 minutes total. You can spread it across a couple of sessions if you need to.

The payoff: a Claude Code instance that knows your role, your people, your projects, and your communication style -- and shows up every morning with a briefing tailored to your actual day.

---

## Prerequisites

Before you start, make sure you have:

- **Claude Code installed.** Follow Anthropic's official setup guide: [https://docs.anthropic.com/en/docs/claude-code](https://docs.anthropic.com/en/docs/claude-code)
- **A Claude subscription or API key.** Claude Pro ($20/mo) or Claude Max ($100/mo) work. An Anthropic API key also works if you prefer usage-based billing.
- **A project management tool.** This system was built around Monday.com, but the patterns (boards, pulses, groups, status columns) translate to Asana, ClickUp, Notion, or whatever you use. You will need API access to your tool.
- **About 90 minutes** for the full setup. The intake interview is the biggest chunk (45-60 min).
- **Optional but recommended:** An AI note-taker like Plaud, Otter, or Granola. One of the highest-value use cases is feeding meeting transcripts to your Chief of Staff for digestion -- action items, pulse creation, and follow-up drafts. Having a note-taker means every meeting automatically becomes input.

---

## Step 1: Pre-work -- Pull Your Existing AI Context (15 min)

**File:** `01-prework/pull-your-context.md`

Most people who are interested in this system have already spent hours describing their role, preferences, and projects to ChatGPT, Claude, or Gemini. That context is gold. Don't redo that work.

Before the intake interview, export your existing AI conversations -- the ones where you explained your company, your team, your goals, your pet peeves about how AI writes. Even partial context saves you 20-30 minutes in the interview.

Open `01-prework/pull-your-context.md` for specific instructions on what to export and how to bring it into the intake.

---

## Step 2: Run the Intake Interview (45-60 min)

This is the core of the setup. Claude interviews you conversationally and builds your CLAUDE.md -- the instruction file that turns a generic AI into *your* AI.

### Setup

1. Copy `02-intake/intake-interview.md` into your Claude Code commands directory:
   ```
   cp 02-intake/intake-interview.md ~/.claude/commands/intake.md
   ```

2. Open Claude Code in the directory where you want your workspace to live. This is your working directory -- where your CLAUDE.md, project folders, and skills will live going forward.
   ```
   cd ~/Desktop/My-Projects
   claude
   ```

3. Run the intake command:
   ```
   /intake
   ```

### What happens during the interview

Claude will walk you through four phases:

**Phase 1: About You** -- Your role, your company, your direct reports, how you communicate, what you hate in AI writing. This is where personality gets baked in.

**Phase 2: Goals and Projects** -- Your quarterly goals (or whatever planning cadence you use), active projects, key deadlines, who owns what. This becomes the "Active Projects Status" section of your CLAUDE.md.

**Phase 3: Self-Improvement Seed** -- What has AI gotten right for you? What does it consistently get wrong? These become your first memory entries -- corrections that persist across sessions so Claude stops making the same mistakes.

**Phase 4: Assembly** -- Claude takes everything from the first three phases and builds your CLAUDE.md, starter memory files, and workspace structure.

At the end of this step, you will have a working CLAUDE.md in your workspace directory. Read through it. Edit anything that feels off. This file is yours -- Claude proposes, you decide.

---

## Step 3: Set Up Permissions

**File:** `04-guides/permissions-setup.md`

By default, Claude Code asks permission before every single action -- reading a file, running a command, posting to Monday.com. This is safe but exhausting. You will click "Allow" hundreds of times in your first session without this step.

Create one file (`settings.local.json` in your workspace's `.claude/` folder) and paste the starter template from the guide. This pre-approves categories of actions so your Chief of Staff can actually work without constant interruption.

Open `04-guides/permissions-setup.md` for the template, what each rule does, and how to customize for your comfort level.

**This takes 2 minutes and saves hours of frustration.** Do it before your first `/gm`.

---

## Step 4: Connect MCP Servers

**File:** `04-guides/mcp-setup.md`

MCP (Model Context Protocol) servers are how Claude Code connects to external tools -- your project management board, your calendar, your Slack, your email. Without at least one MCP server, your Chief of Staff can read files and write code but cannot see your actual work.

Start with one server. Get comfortable. Add more over time.

### Recommended order of impact

| Priority | Server | What it enables |
|----------|--------|-----------------|
| 1 | **Monday.com** (or your PM tool) | `/gm` morning briefing, `/wrap` end-of-day, pulse creation, notification triage. This is the backbone. |
| 2 | **Google Calendar** | Meeting awareness, schedule context, time-based decisions about where to place tasks. |
| 3 | **Slack** | Notification triage, drafted replies, channel monitoring, message sending (with your approval). |
| 4 | **Gmail** | Email triage, draft replies, inbox management. |
| 5 | **Google Drive** | Document access, sharing files, reading and writing to shared folders. |

Monday.com is the quickest to connect -- you just need an API token from your Monday.com admin panel. The guide in `04-guides/mcp-setup.md` walks through each server step by step.

You do not need all five to start. The system works with just your PM tool connected. Everything else adds layers.

---

## Step 5: Customize Your Commands

Commands are the slash-commands that power your daily rhythm. The two that matter most:

- **`/gm`** -- Your morning briefing. Pulls today's calendar, board state, and unread notifications. Tells you what matters today.
- **`/wrap`** -- Your end-of-day save. Updates your CLAUDE.md, logs what got done, moves the "Pick Up Here" pointer for tomorrow.

### Setup

1. Copy the templates into your commands directory:
   ```
   cp 03-templates/commands/gm.md.template ~/.claude/commands/gm.md
   cp 03-templates/commands/wrap.md.template ~/.claude/commands/wrap.md
   ```

2. Open each file and fill in your specifics:
   - **Board IDs** -- Which boards does Claude check in the morning? (Your intake interview output will have these if you use Monday.com.)
   - **Column IDs** -- Status columns, date columns, person columns. These vary by board.
   - **Group IDs** -- "Today," "This Week," "Inbox," etc. Whatever your board structure looks like.

3. If something is not clear, ask Claude. Open Claude Code and say: *"Help me fill in the board IDs and column IDs for my /gm command."* It can query your Monday.com API to find the right values.

---

## Step 6: Run Your First /gm

This is the moment it all comes together.

1. Open Claude Code in your workspace directory.

2. Type:
   ```
   /gm
   ```

3. Claude will:
   - Check the current date and time
   - Pull your calendar for today
   - Read your board state (what is in Today, what is overdue, what is coming up)
   - Check unread notifications
   - Give you a briefing

4. **Review everything it shows you.** The first few briefings will have mistakes -- wrong priorities, missing context, names it does not recognize yet. That is normal and expected.

5. **Correct what is wrong.** Say things like:
   - *"That meeting is Paul's, not mine."*
   - *"Brian's name is spelled Herzig, not Herzog."*
   - *"Don't flag Slack notifications from that channel -- it's noise."*

   These corrections get stored in memory and will not need to be repeated.

This is Day 1 of your AI Chief of Staff.

---

## Step 7: Build Trust Over Time

**Files:** `04-guides/trust-building.md` and `04-guides/first-thirty-days.md`

The system gets dramatically better the longer you use it. Here is the rough arc:

**Week 1-2: Read-only mode.** Claude observes and recommends. It reads your board, your calendar, your notifications -- and tells you what it sees. You make all the decisions. You correct mistakes. The CLAUDE.md and memory files grow.

**Week 3-4: Light write access.** You start letting Claude draft pulse updates, compose Slack messages (with your approval before sending), and triage notifications into categories. You are still approving everything, but the drafts are getting good.

**Month 2+: Trusted operations.** Claude moves pulses between groups, creates items on other people's boards, sends pre-approved message types, and runs more complex workflows. The approval loop gets shorter because the judgment has been calibrated.

**The long CLAUDE.md is a feature, not a bug.** It might grow to 300+ lines. That is the point. Every line is context that makes tomorrow's briefing smarter than today's. It is the cockpit instrument panel -- the more gauges you have, the better you can fly.

Read `04-guides/trust-building.md` for specific milestones and `04-guides/first-thirty-days.md` for a day-by-day guide of what to focus on.

---

## For Teams: Scaling Beyond Yourself

**File:** `04-guides/tiered-access.md`

Once you have proven the system works for you -- give it 2-4 weeks -- you can start onboarding team members at different access tiers.

The intake interview works for anyone on your team. The difference is scope: a department head gets their own CLAUDE.md with their goals and their board IDs. A team lead might get a lighter version focused on their specific workflow.

Tiered access means you control how much autonomy each person's Claude instance gets:
- **Tier 1 (Read-only):** Briefings and recommendations only.
- **Tier 2 (Draft):** Can draft updates and messages, but a human approves before anything is sent.
- **Tier 3 (Execute):** Can create pulses, send pre-approved message types, and manage routine workflows independently.

See `04-guides/tiered-access.md` for the full framework and rollout plan.

---

## Quick Reference

| Step | Time | What you get |
|------|------|--------------|
| Pre-work | 15 min | Existing AI context exported and ready |
| Intake interview | 45-60 min | Working CLAUDE.md + starter memory files |
| Permissions setup | 2 min | No more "Allow" prompts for routine actions |
| MCP setup | 15-30 min | Claude connected to your tools |
| Command customization | 15 min | `/gm` and `/wrap` configured for your boards |
| First `/gm` | 5 min | Your first AI-powered morning briefing |
| Trust building | Ongoing | A system that gets smarter every day |

---

## Stuck?

- **Claude Code is not recognizing my commands:** Make sure the `.md` files are in `~/.claude/commands/` (not a subdirectory).
- **MCP server is not connecting:** Check that your API token is set as an environment variable and that your `.mcp.json` file is in your workspace root.
- **The briefing is pulling wrong data:** This is normal in Week 1. Correct it in conversation and Claude will remember.
- **I want to change my CLAUDE.md structure:** Go for it. The intake interview gives you a solid starting point, but the file is yours to edit however you want.

If something is genuinely broken, open an issue on the repo. If something is just not quite right, tell Claude -- that is literally how the system improves.
