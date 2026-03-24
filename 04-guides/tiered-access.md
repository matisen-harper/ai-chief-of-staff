# Tiered Access Model

Not everyone needs the full chief of staff. A branch manager doesn't need Gmail write access. An individual contributor doesn't need board automation. This guide defines three tiers so you can scale the system across your organization without overspending or over-complicating.

---

## Tier 1 -- Full Chief of Staff (Executives and Leadership)

This is the complete system. Full MCP access, daily workflows, custom skills, active memory.

**Who it's for:** C-suite, department heads, anyone managing 5+ direct reports and a full project board.

**MCP connections:**
- Monday.com (read + write)
- Google Calendar (read + write)
- Slack (read + write)
- Gmail (read + write)
- Google Drive (read + write)

**Capabilities:**
- Full /gm morning briefing (calendar, board state, notification triage, Slack scan)
- Full /wrap end-of-day process (session save, velocity tracking, board cleanup)
- Custom skills for their domain (meeting digest, people lookup, strategy reference)
- Memory system active with all four types (feedback, project, user, reference)
- Trust progression applies -- start read-only, graduate to autonomous actions
- Pulse creation, updates, and board management
- Draft and send Slack messages and emails (with approval gates)
- Meeting prep and post-meeting action item extraction

**Cost per person:**
- Claude Max subscription: $100/month (recommended for heavy daily use -- higher rate limits)
- Claude Pro subscription: $20/month (works fine if usage is moderate)
- MCP token costs are negligible for most setups (Monday.com is free via their hosted MCP, Google APIs have generous free tiers)

**Setup time:** 2-3 hours for initial configuration, then ongoing refinement over the first month.

**When it's worth it:** When the person's time is expensive enough that saving 30-60 minutes per day justifies the cost and setup effort. For most executives, that math is obvious.

---

## Tier 2 -- Briefing Assistant (Managers)

A simplified version focused on awareness and preparation, not delegation.

**Who it's for:** Branch managers, team leads, department managers. People who need to know what's happening but don't need full automation of their workflow.

**MCP connections:**
- Monday.com (read-only)
- Google Calendar (read-only)
- No Slack write access
- No Gmail access
- No Drive access (or read-only if needed)

**Capabilities:**
- Simplified /gm -- calendar review and board state summary. No notification triage or Slack scanning.
- Meeting prep -- pull relevant board items and context before a meeting
- Meeting digest -- process a transcript into summary and action items
- Board visibility -- "What's the status of Project X?" or "What did my team complete this week?"
- No pulse creation or modification
- No message drafting or sending

**Cost per person:**
- Claude Pro subscription: $20/month
- Or API key with a monthly spending limit (useful if you want to control costs tightly)

**Setup time:** 1 hour. Simpler CLAUDE.md (role, team, goals -- no workflow automation rules). One or two MCP connections.

**What's different from Tier 1:** No write access anywhere. The AI reads and reports but doesn't act. Think of it as a briefing book that updates itself every morning, not a chief of staff that manages your board.

**When it's worth it:** When someone spends 20+ minutes a day just figuring out what's going on across their team's boards and calendars. The briefing assistant compresses that into 2-3 minutes.

---

## Tier 3 -- Personal AI (Individual Contributors)

No system integrations. Just Claude as a personal thinking partner and productivity tool.

**Who it's for:** Anyone who works at a computer. Salespeople, coordinators, specialists, analysts. People who could benefit from AI assistance but don't need access to company systems through it.

**MCP connections:** None.

**Capabilities:**
- Personal CLAUDE.md with their role, goals, communication style, and preferences
- Can run the intake interview for a personalized setup
- General AI assistance: writing, analysis, brainstorming, problem-solving
- Role-specific help: draft emails, prepare for difficult conversations, analyze data, learn new skills
- No access to company boards, calendars, or messaging through Claude
- They can still copy-paste information into Claude for analysis -- just no live integration

**Cost per person:**
- Claude Pro subscription: $20/month
- Or free tier (limited but functional for occasional use)

**Setup time:** 30 minutes. Run the intake interview, get a basic CLAUDE.md, start using it.

**When it's worth it:** Almost always. Even without MCP connections, a well-configured Claude with a personal CLAUDE.md is significantly more useful than default Claude. The CLAUDE.md alone -- capturing their role, how they communicate, what they're working on -- makes every interaction more relevant.

---

## How to Roll Out

Scaling from one person to many is where most AI initiatives fail. They try to do too much too fast, or they roll out without proving the value first. Here's the sequence that works:

### Phase 1: Prove It (Weeks 1-4)

One person (you) runs the full Tier 1 system daily. Document what works, what doesn't, and what's saving real time. You need to be genuinely enthusiastic about it before you can sell anyone else on the effort.

Milestone: You can articulate, with specific examples, how the system saved you time this week.

### Phase 2: Pilot (Weeks 5-8)

Pick 1-2 people who are technically comfortable and AI-curious. They should be the kind of people who would set this up on their own if you showed them how. This minimizes your support burden while you're still learning to teach it.

Set them up as Tier 1 or Tier 2 depending on their role. Walk them through the intake interview. Check in weekly to troubleshoot and collect feedback.

Milestone: Your pilot users are running /gm independently and finding value without your help.

### Phase 3: Leadership Team (Weeks 9-12)

Expand to your full leadership team. By now you have documentation, a proven workflow, and two people who can help troubleshoot. Set each leader up at the tier that matches their role.

Run a 30-minute setup session with each person. Do the intake interview live. Connect their first MCP server. Show them /gm. Let them run it for a week, then follow up.

Milestone: Daily /gm adoption across the leadership team.

### Phase 4: Managers (Month 4+)

Roll out Tier 2 to managers. This is simpler -- fewer MCP connections, no write access, shorter setup. Can often be done in a group session.

### Phase 5: Individual Contributors (Optional)

Offer Tier 3 as a self-serve option. Share the intake interview and CLAUDE.md template. Let people opt in. Some will love it, some won't use it. That's fine.

---

## Meeting Notes at Scale

One of the highest-value features is meeting digestion -- feeding a transcript to Claude and getting back a summary, action items, and drafted pulse updates. When scaling to multiple people, you need a plan for how meeting transcripts get to each person's AI.

### Option 1: Shared Note-Taker

One account (Plaud, Otter, Fireflies, etc.) records all meetings. Transcripts go to a shared folder (Google Drive or local). Each person's AI pulls from the shared folder.

Pros: Lowest cost, single source of truth.
Cons: Someone has to manage the shared folder. Privacy considerations if sensitive meetings are recorded.

### Option 2: Meeting Organizer Exports

The person who runs the meeting exports the transcript and shares it with attendees. Each person feeds it to their own AI.

Pros: Natural ownership. Organizer controls what's shared.
Cons: Extra step for the organizer. Sometimes doesn't happen.

### Option 3: Individual Note-Takers

Each person has their own recording device or app. They capture their own meetings and feed their own AI.

Pros: Lowest friction. No dependency on others. Each person's AI only sees meetings they attended.
Cons: Highest cost (multiple subscriptions). Redundant recordings of the same meeting.

### Recommendation

Start with Option 2 for leadership meetings and Option 3 for 1-on-1s. Most leaders will naturally gravitate toward their own recording device once they see the value of meeting digests. The cost of a second Plaud or Otter subscription is trivial compared to the time saved.

Configure the /digest skill template in each person's CLAUDE.md to match their preferred output format (some want bullet points, some want narrative, some want just the action items).
