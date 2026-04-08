# AI Chief of Staff

**Build your own AI Chief of Staff using Claude Code and MCP servers.**

I used to spend maybe 20% of my time working with AI and the other 80% bouncing between Monday.com, Slack, email, calendars, and spreadsheets. After 28 sessions building this system, those numbers flipped. I now spend 80% of my time in the terminal with my AI Chief of Staff and 20% doing everything else. The AI isn't a tool I check. It's the cockpit I operate from.

My name is Cameron Brown. I'm the CEO of Einstein Moving Company — ~$24M in revenue, 400+ employees, 10 branches across Texas and Florida. I built this system because I needed something that actually understood my business: my people, my goals, my communication style, my weekly rhythms. Not a chatbot. A chief of staff.

This repo gives you everything you need to build your own.

---

## What This Repo Is

Templates, an intake interview, setup guides, and real examples pulled directly from my working system.

Here's the thing — the magic isn't in any single file. It's in the `CLAUDE.md` that sits at the root of your workspace. That file becomes the AI's brain. It knows your org chart, your quarterly goals, your board structure, your preferences, your people's quirks. A long, detailed `CLAUDE.md` is a feature, not a bug. It's what separates "hey Claude, summarize this" from "good morning, here's what's on your plate today, and by the way — Brian still hasn't responded to that scrum proposal."

This repo walks you through building that file from scratch, connecting your tools, and running your first morning briefing.

## Who This Is For

CEOs, operators, and department leads at companies doing $10-50M in revenue. Anyone who:

- Manages projects, people, and priorities through digital tools
- Has a Monday.com board (or similar) that's become their second brain
- Spends too much time context-switching between apps
- Wants an AI that knows their business deeply, not just answers questions generically

You don't need to be technical. I'm not a developer. I prototype in plain HTML/CSS/JS — no frameworks, no build tools. If you can follow instructions and spend an hour answering questions honestly, you can build this.

## What You Need

- **Claude Code** — requires a Claude Pro ($20/mo) or Max ($100/mo) subscription. Max recommended if you're going to use this daily.
- **At least one MCP server** — Monday.com is the best starting point. Gmail, Google Calendar, Google Drive, and Slack are all supported and covered in the guides.
- **About an hour** for the intake interview, where Claude builds your custom `CLAUDE.md` by asking you about your business, your team, your tools, and how you work.
- **A willingness to iterate.** Session 1 won't feel like session 28. The system gets smarter as you use it and correct it.

## How It Works

### Step 1: Pre-work
Pull context from your existing AI conversations — ChatGPT history, Claude chats, whatever you've got. The more raw material you bring to the intake, the better your `CLAUDE.md` will be on day one.

### Step 2: Intake Interview
Run the intake interview inside Claude Code. It asks you ~40 structured questions about your role, your team, your tools, your goals, and your communication style. Then it generates your custom `CLAUDE.md`, skill files, and command templates.

### Step 3: MCP Setup
Connect Claude Code to your tools. Start with one (Monday.com is ideal), get that working, then layer in others. The setup guide walks you through each connection.

### Step 4: First /gm Run
Type `/gm` in your terminal. Your AI Chief of Staff checks your calendar, scans your boards, reviews notifications, and gives you a morning briefing. That's when it clicks.

## Repo Structure

```
ai-chief-of-staff/
├── README.md                        # You are here
├── GETTING-STARTED.md               # Step-by-step setup walkthrough
├── 01-prework/
│   └── pull-your-context.md         # How to gather context from existing AI tools
├── 02-intake/
│   ├── intake-interview.md          # The interview script Claude runs with you
│   └── questionnaire-reference.md   # All ~40 questions for review before starting
├── 03-templates/
│   ├── CLAUDE.md.template           # Workspace CLAUDE.md starter template
│   ├── mcp.json.template            # MCP server configuration template
│   ├── commands/
│   │   ├── gm.md.template           # Morning briefing command
│   │   └── wrap.md.template         # End-of-day wrap command
│   ├── skills/
│   │   ├── people/SKILL.md.template          # Org chart and people context
│   │   ├── board-reference/SKILL.md.template # Board IDs, column mappings, group IDs
│   │   ├── digest/SKILL.md.template          # Meeting and document digest skill
│   │   └── meeting-prep/SKILL.md.template    # Universal meeting prep framework
│   └── memory/
│       └── MEMORY.md.template       # Persistent memory system starter
├── 04-guides/
│   ├── mcp-setup.md                 # Connecting Monday.com, Slack, Gmail, etc.
│   ├── monday-workflow.md           # Pulse creation rules, board routing, triage
│   ├── trust-building.md            # How to train the AI through corrections
│   ├── tiered-access.md             # Scaling from one user to a full team
│   ├── first-thirty-days.md        # What to focus on in weeks 1-4
│   └── memory-patterns.md          # API gotchas, workflow patterns, lessons learned
├── 05-examples/
│   ├── cameron-claude-md.md         # My actual CLAUDE.md (sanitized)
│   ├── cameron-gm.md               # My /gm command
│   ├── cameron-wrap.md              # My /wrap command
│   └── cameron-questionnaire.md     # My completed intake answers
├── tips/                            # Lessons learned from running COS in production
│   ├── README.md                    # Index of all tips
│   └── 001-separate-concerns-in-skills.md  # Don't overload a single skill
└── CHANGELOG.md                     # Version history
```

## Tiered Access

The system scales beyond just you. Here's the model I'm rolling out at Einstein:

- **Tier 1 — Full MCP (read + write).** The complete cockpit. Claude reads your boards, writes updates, sends messages, manages your calendar. This is what I use daily.
- **Tier 2 — Read-only briefings.** Department leads get morning digests and board summaries without write access. Lower risk, still high value.
- **Tier 3 — Claude Pro, no MCP.** Team members use Claude with a shared `CLAUDE.md` for context but no direct tool connections. Good for getting people comfortable before upgrading.

The `04-guides/tiered-access.md` file covers the full rollout framework.

## The Real Unlock

My favorite part: the memory system. Every time you correct the AI — "that's not how we score goals" or "don't default to the Today group just because we're working on it now" — it stores that correction in a memory file. Session over session, the system accumulates judgment. By session 10, it stops making mistakes you've already corrected. By session 20, it's anticipating things you haven't asked for yet.

That's the difference between a chatbot and a chief of staff. A chatbot answers questions. A chief of staff learns how you think.

## A Note on Investment

I want to be straight with you: this isn't a 15-minute setup. The intake interview alone takes about an hour. Getting your first MCP server connected and stable might take another hour. And then there's the daily work of correcting, refining, and building trust with the system over your first 30 days.

But if you're a CEO or operator spending 2-3 hours a day on task management, communication routing, and context-switching between tools — this pays for itself in the first week.

## Credits and Inspiration

- [mimurchison/claude-chief-of-staff](https://github.com/mimurchison/claude-chief-of-staff) — The repo that started this whole thread. My system diverged significantly, but this was the spark.
- **Wade Foster** (Zapier CEO) — His writing on AI-native workflows and the tiered rollout model shaped how I think about deploying this across a team.
- **Obie Fernandez** — His framework for AI agent deployment and the trust-building curve influenced the `first-thirty-days.md` guide.
- **Anthropic** — For building Claude Code and MCP, the infrastructure that makes all of this possible.

## About Einstein Moving Company

Einstein Moving Company is a full-service moving company operating across Texas and Florida. ~$24M revenue, 400+ employees, ~75 trucks, 10 branches. We move people for a living. Our brand promise: "The Smart Move."

If you want to see what an AI Chief of Staff looks like in action at a mid-market company, the `05-examples/` folder has real (sanitized) files from my system.

---

Built by [Cameron Brown](https://github.com/einsteinadmin), CEO of Einstein Moving Company.

Questions, feedback, or war stories from building your own? Open an issue or reach out.
