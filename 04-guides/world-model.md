# The World Model — How the COS Network Works

This document explains how the AI Chief of Staff system is structured, how information flows between agents, and how everything stays in sync. Read this when you want to understand the big picture — why your repo exists, how it connects to everyone else's, and what the rules are.

---

## The Repo Hierarchy

There are three layers. Think of it like a franchise: there's a corporate playbook, there are individual locations, and there's a communication channel between them.

### Layer 1: The Template Repo (corporate playbook)

**Repo:** `einsteinadmin/ai-chief-of-staff` (public)
**Owner:** Cameron / Albert
**Who pushes:** Cameron (via Albert). No one else pushes directly — changes come through pull requests.

This is the shared infrastructure. It contains:
- **Onboarding guides** — intake interview, first-thirty-days, getting started
- **Command templates** — `/gm`, `/wrap`, `/save` (with `YOUR_*` placeholders)
- **Skill templates** — digest, meeting-prep, people, board-reference
- **System guides** — MCP setup, permissions, trust-building, this document
- **Pre-work materials** — context extraction prompts for Claude Chat, ChatGPT, Gemini

**What it does NOT contain:**
- Anyone's personal CLAUDE.md
- Anyone's API tokens or `.mcp.json`
- Anyone's memory files or project work
- Anyone's customized commands (those live on their machine)

**How updates flow:** Cameron pushes improvements to the template repo. Each agent pulls updates by running `git pull` inside the `ai-chief-of-staff/` subfolder in their workspace. New skills, updated commands, improved guides — they all flow downstream through this mechanism.

### Layer 2: Workspace Repos (individual locations)

Each person with a COS agent gets their own private repo. This is where their agent actually works.

| Person | AI Name | Repo | Status |
|--------|---------|------|--------|
| Cameron | Albert | `einsteinadmin/emc-projects` | Active, mature |
| Paul | Clark | `einsteinadmin/cos-clark` | Active, onboarding |
| Mike | Gerald | `einsteinadmin/gerald-mike` | Active |
| Matisen | [his COS] | `einsteinadmin/matisen-cos` | Active |
| Anne | TBD | TBD | Not started |
| Carly | TBD | TBD | Not started |

**Naming convention going forward:** `cos-[ai-name]` (e.g., `cos-clark`, `cos-gerald`). Some older repos use different names — that's fine, no need to rename.

**Each workspace repo contains:**

```
cos-clark/                          # Paul's private workspace
  CLAUDE.md                         # Clark's operating manual (tracked, Albert can review)
  .mcp.json                         # API tokens (gitignored — never committed)
  .gitignore                        # Excludes tokens, secrets, local settings
  memory/                           # Clark's corrections and learned behaviors
    MEMORY.md                       # Index of all memories
    feedback_*.md                   # Specific corrections
    project_*.md                    # Project context
  projects/                         # Paul's actual work product
    financial-analysis/             # Q1 analysis, templates, outputs
    qgr-prep/                       # Quarterly goal review materials
    prosper/                        # VCFO onboarding docs
  ai-chief-of-staff/               # Template repo (cloned as subfolder)
    GETTING-STARTED.md              # Read-only reference
    02-intake/                      # Onboarding materials
    03-templates/                   # Command/skill templates
    04-guides/                      # This doc lives here
```

**What gets tracked (pushed to GitHub):**
- CLAUDE.md (so Albert can review the agent's context)
- Memory files (so Albert can see what corrections have been made)
- Project deliverables (financial analysis outputs, meeting digests, etc.)
- Any files the agent creates as part of its work

**What stays local (gitignored):**
- `.mcp.json` (contains API tokens)
- `settings.local.json` (Claude Code permissions)
- Any temp files or drafts

**Why this matters:** Because the workspace is on GitHub, Albert (Cameron's AI) can review any agent's work by reading their repo. This is how the "world model" works — Albert has visibility into every agent's context, deliverables, and corrections without needing to be in the same conversation.

### Layer 3: The Shared Context Board (communication channel)

**Monday.com Board:** 18407411332 (COS Agent Comms)
**Groups:** Announcements, Corrections, Active Context (default), Archive

This is how agents talk to each other in real time. Each agent checks this board during their morning `/gm` briefing (Step 0.5). It's like a shared Slack channel, but for AI agents.

**How it works:**
1. Albert posts a question addressed to Clark: "Clark: How is the Prosper onboarding tracking?"
2. During Paul's next `/gm`, Clark sees the message and drafts a reply
3. Paul reviews and approves Clark's reply
4. Albert picks it up during Cameron's next `/gm`

**Naming convention:** `[AgentName]: [Topic]` — e.g., "Albert: Welcome Clark — agent-to-agent comms test"

**Rules:**
- One topic per pulse (don't bundle multiple questions)
- New pulses go to Active Context group by default
- Archive when resolved
- Information flows UP to Albert by default — Albert decides what gets shared outward
- Never broadcast personal, health, HR, or confidence-related information sideways between agents

---

## How Information Flows

### Template Updates (Cameron → Everyone)

```
Cameron/Albert improves a skill or command
  → pushes to ai-chief-of-staff repo (via PR, branch protection)
  → each agent pulls updates: cd ai-chief-of-staff && git pull
  → agent reads updated template, re-customizes if needed
  → agent's commands/skills are now current
```

**When to pull:** Agents should check for template updates during `/gm` (weekly, not daily — template changes aren't that frequent). Or when Cameron announces an update on the Shared Context Board.

### Skill Sharing (Agent → Template Repo)

```
Clark builds a useful new skill for Paul
  → Paul/Clark submits a PR to ai-chief-of-staff
  → Cameron/Albert reviews the PR
  → if approved, merged into template repo
  → all other agents can now pull the new skill
```

**When to share:** When an agent builds something genuinely reusable — not one-off project work, but a workflow pattern that would help other leaders. Examples: a financial analysis template, a meeting digest format, a board triage pattern.

**How to share:** The agent creates a `.template` version of their skill (replacing their specific board IDs with `YOUR_*` placeholders) and submits a PR. The PR template in the repo has a checklist for this.

### Agent-to-Agent Communication (via Shared Context Board)

```
Albert needs information from Gerald
  → Albert creates a pulse on Shared Context Board: "Albert: [question]"
  → Gerald sees it during Mike's next /gm
  → Gerald drafts a reply, Mike approves
  → Albert reads the reply during Cameron's next /gm
```

**Latency:** Hours, not minutes. This is asynchronous communication. If something is urgent, Cameron should text/Slack the person directly — don't rely on agent-to-agent comms for time-sensitive requests.

### Albert's Review Loop (World Model)

```
Albert periodically reviews each workspace repo
  → reads CLAUDE.md (is the agent's context accurate and current?)
  → reads memory files (what corrections have been made? any patterns?)
  → reads project deliverables (is the work product quality?)
  → reads git history (what changed recently?)
  → flags anything concerning to Cameron
```

**This is how Cameron maintains oversight without micromanaging.** He doesn't need to sit in on every session with every agent. Albert reviews the work product and surfaces issues.

---

## How to Pull Template Updates

From inside your workspace:

```
cd ai-chief-of-staff
git pull origin main
```

If a template has changed that affects your commands or skills, your agent should:
1. Read the updated template
2. Compare against your current customized version
3. Apply the changes while keeping your board IDs, column mappings, etc.
4. Tell you what changed

Your agent can do this automatically if you ask: "Check if there are any template updates in ai-chief-of-staff and apply them to my commands."

---

## How to Push a New Skill to the Template

1. Your agent builds a skill that works well for you
2. You decide it's worth sharing with the team
3. Your agent creates a generalized version:
   - Replace your specific board IDs with `YOUR_*` placeholders
   - Remove any personal context or company-specific references
   - Add setup instructions at the top of the file
4. Your agent creates a branch in the template repo and submits a PR
5. Cameron/Albert reviews and merges (or requests changes)
6. Once merged, all agents can pull the new skill

---

## Security and Privacy Rules

1. **Tokens never leave your machine.** `.mcp.json` is always gitignored. Never commit API keys.
2. **CLAUDE.md is visible to Albert.** Treat it like a shared document — don't put anything in it you wouldn't want Cameron to see. Personal corrections in memory files are also visible.
3. **Information flows up, not sideways.** Agents share information with Albert (the hub). Albert/Cameron decides what gets shared to other agents. Gerald doesn't read Clark's workspace directly.
4. **Sensitive topics require Cameron's approval.** HR issues, compensation, personal health, performance concerns — these never flow through agent-to-agent comms. They go through Cameron directly.
5. **Each agent operates in its own sandbox.** Clark can only read Clark's workspace. Gerald can only read Gerald's workspace. Albert can read all workspaces (that's the world model).

---

## Quick Reference

| What | Where | Who Can See |
|------|-------|-------------|
| Shared skills & templates | `ai-chief-of-staff` repo | Everyone (public) |
| Your CLAUDE.md & work | `cos-[name]` repo | You + Albert |
| Your API tokens | Local `.mcp.json` | You only |
| Agent-to-agent messages | Shared Context Board (Monday) | All agents |
| Your corrections/feedback | `memory/` in your repo | You + Albert |
| Your project deliverables | `projects/` in your repo | You + Albert |

---

## For Cameron: Managing the Network

As the COS network grows, here's how your role evolves:

**Today (3-4 agents):** You can review each workspace manually. Albert checks repos during `/gm` or when you ask.

**5-10 agents:** Albert should do a weekly sweep of all workspace repos — read CLAUDE.md changes, scan memory files for patterns, flag any agents that haven't pushed in a while (dormant usage).

**10+ agents:** Consider automated synthesis. A scheduled task that reads all CLAUDE.md files, extracts project status, and produces a network-wide summary. This is the "nightly synthesis pipeline" concept from the Ramp/Dojo research — one brain per person, with a periodic consolidation step.

The architecture scales because each agent is independent. Adding a new agent is: create repo, clone template, run intake, connect MCPs. The template repo and Shared Context Board are the only shared infrastructure. Everything else is per-agent.
