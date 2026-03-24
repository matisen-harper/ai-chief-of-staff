# Trust Building and Guardrails

An AI chief of staff with access to your project boards, calendar, Slack, and email is powerful. It's also a system that can embarrass you, create confusion, and waste your time if you give it too much authority too soon.

This guide covers how trust develops, what mistakes to avoid, and how the memory system makes the AI permanently smarter over time.

---

## The Trust Progression

Think of this like onboarding a new hire. You wouldn't hand someone the company credit card on day one. Same principle here.

### Weeks 1-2: Read-Only

Claude observes your workflow. It pulls data from your boards, reads your calendar, scans your notifications. It recommends actions, but you execute everything manually.

What Claude does:
- Summarizes your board state
- Lists your calendar for the day
- Triages notifications into categories (urgent / reply needed / FYI / stale)
- Recommends pulse updates, priorities, and scheduling changes
- Drafts nothing. Posts nothing. Creates nothing.

What you do:
- Execute every suggestion manually
- Correct every error you see (wrong priority, wrong person, wrong board)
- Add context Claude is missing ("That meeting was cancelled" or "Brian already handled that")

Why this matters: Every correction becomes a memory. By the end of week 2, Claude has 10-15 corrections stored and is noticeably better than day 1.

### Weeks 3-4: Read + Draft

Claude starts producing output, but you approve everything before it goes anywhere.

What Claude does:
- Drafts pulse updates (you review, then post)
- Drafts Slack messages (you review, then send)
- Suggests new pulses with names, priorities, dates, and LOW estimates
- Prepares meeting briefs
- Digests meeting transcripts into action items

What you do:
- Review every draft before it's posted
- Edit drafts to match your voice (and tell Claude what you changed and why)
- Approve or reject suggested pulses

### Month 2: Read + Write with Approval

Claude creates real items in your systems, but always asks first.

What Claude does:
- Creates pulses on your boards (after asking)
- Posts updates to pulses (after asking)
- Sends Slack messages (after drafting and getting your OK)
- Moves items between board groups
- Marks items Done when you confirm completion

What you do:
- Approve, edit, or reject each action
- Corrections are less frequent now -- the system knows your patterns
- Start delegating routine tasks: "Clean up my Inbox" or "Triage my notifications and draft replies"

### Month 3+: Read + Write with Standing Permissions

Claude handles routine operations autonomously. You define the boundaries.

Examples of standing permissions:
- "You can always move items from Inbox to This Week if they have a date and LOW estimate"
- "You can post pulse updates on my board without asking"
- "Always triage notifications during /gm -- I'll review your categories but you don't need to ask first"
- "Never send Slack messages without approval" (some permissions you may never grant, and that's fine)

What you do:
- Spot-check Claude's autonomous actions periodically
- Add or revoke permissions as trust evolves
- Focus on the work, not the system management

---

## Common Mistakes (and How to Avoid Them)

### 1. Giving write access before Claude understands your context

The result: duplicate pulses, items on the wrong board, updates addressed to the wrong person, embarrassing Slack messages that don't sound like you.

The fix: Stay in read-only mode until you've corrected at least 10 errors. Those corrections are what teach Claude your specific setup.

### 2. Not correcting small errors

If Claude puts an item in This Week and it should be in Today, say so. If it estimates a LOW of 3 and it's really a 5, correct it. If it calls someone by the wrong name or routes something to the wrong board, flag it immediately.

Small errors compound. If you let them slide, Claude learns that its mistakes are acceptable. Each correction creates a memory that prevents the same mistake forever.

### 3. Treating it like a chatbot

A chatbot answers questions. A chief of staff does work. The system gets dramatically more useful when you give it tasks, not just queries.

Instead of: "What's on my calendar today?"
Try: "Run my morning briefing -- calendar, board state, notification triage, and tell me what I should focus on."

Instead of: "What's the status of the fleet safety project?"
Try: "Pull the fleet safety status, compare it to last week, and draft a pulse update for the team."

### 4. Under-investing in CLAUDE.md

Your CLAUDE.md file is the single most important piece of the system. It's the instruction manual Claude reads at the start of every session. If it's thin, Claude guesses. If it's thorough, Claude knows.

A good CLAUDE.md after 30 days is 200-400 lines. It includes your role, your people, your goals, your tools, your preferences, your hard rules, and a "Pick Up Here" section that serves as a session-to-session handoff.

The long CLAUDE.md is the feature, not a bug. Every line saves you from repeating yourself.

### 5. Trying to build everything at once

The system has skills, workflows, MCP servers, memory files, and custom automations. If you try to set up all of it in week 1, you'll get overwhelmed and abandon it.

Start with /gm (morning briefing). Do that every day for two weeks. Then add /wrap (end-of-day save). Then add one skill at a time. The system is designed to grow incrementally.

---

## What to Watch For

Even after trust is established, keep an eye on these patterns:

**Board routing assumptions.** Claude might default to putting everything on your board. If an item belongs on someone else's board, correct it. Different people work on different boards -- the routing matters.

**Duplicate pulses.** The "search before create" rule exists because AI assistants love creating new items. If Claude creates a pulse for something that already has one, flag it immediately. The memory system will learn to search first.

**Wrong tone in drafted messages.** Your Slack messages and pulse updates should sound like you, not like a corporate AI. If a draft reads like a press release, edit it and tell Claude what you changed. Over time, it learns your voice.

**Items in the wrong group.** Today means today. This Week means this week. If Claude puts something in Today just because you're discussing it right now, that's wrong -- think about WHEN you'll actually do the work.

**Excessive agreement.** A good chief of staff pushes back. If Claude never challenges your priorities or questions your estimates, configure it to be more direct. Add to your CLAUDE.md: "Challenge me when my reasoning is flawed. Be constructive but don't just agree."

---

## The Memory System

The memory system is what makes Claude permanently smarter instead of resetting every session. There are four types of memory files:

### Feedback Memories (feedback_*.md)

The most important type. These capture corrections -- things Claude got wrong and how to do them right. Examples:

- `feedback_board_routing.md` -- "Always put Amanda's items on the Sky Board, not Cam's Board"
- `feedback_tone_correction.md` -- "Never use 'I'm thrilled to' in any draft"
- `feedback_low_estimation.md` -- "Meeting prep is always LOW 2, not LOW 3"

Every time you correct Claude, it should create or update a feedback memory. These are permanent -- they persist across sessions and prevent the same mistake from happening again.

### Project Memories (project_*.md)

Long-running context about active projects. Status, blockers, key decisions, stakeholders. These save you from re-explaining project background every session.

### User Memories (user_*.md)

Personal preferences and context. Communication style, energy patterns, family context, health awareness. Things that help Claude be a better assistant to you specifically.

### Reference Memories (reference_*.md)

Pointers to external resources. File locations, account details, API keys (stored securely, not in plain text), tool configurations.

### How corrections compound

This is the key insight: each correction makes the system permanently better. A correction on day 3 prevents the same error on day 30, day 60, day 300. After a month of daily use with active correction, you'll have 15-20 memory files, and Claude will feel like it genuinely knows your operation.

The people who get the most value from this system are the ones who correct aggressively in the first two weeks. Don't let anything slide. The 10 seconds it takes to say "That's wrong, here's why" saves you hours over the following months.
