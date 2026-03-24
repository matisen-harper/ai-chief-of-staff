# Monday.com GTD Workflow

This is not a Monday.com tutorial. This is a methodology for running your board as a GTD cockpit -- a single place where everything you owe the world is tracked, prioritized, estimated, and completed.

The system works with Monday.com, but the principles apply to any task board. The key insight: your board is not a to-do list. It's an operating system for your week.

---

## The Fibonacci LOW Scale

Every item on your board gets a Level of Work (LOW) estimate using the Fibonacci sequence. This isn't arbitrary -- the increasing gaps between numbers reflect real uncertainty. You can estimate a 15-minute task accurately. An 8-hour task? Less so. The gaps force honest estimation.

| LOW | Time Estimate | Examples |
|-----|---------------|----------|
| 1 | 15 minutes | Reply to an email, approve a request, quick Slack message |
| 2 | 30-45 minutes | Write a pulse update, review a document, short phone call |
| 3 | 1-2 hours | Draft a proposal, prep for a meeting, build a spreadsheet |
| 5 | 3-4 hours | Deep work session, build a presentation, conduct interviews |
| 8 | 5-6 hours | Full project block, workshop facilitation, major document |
| 13 | 7-8 hours | Full day commitment, training session, site visit |
| 21 | 9-12 hours | Multi-day project sprint, conference attendance |

**Daily LOW** = total effort planned for one day. A realistic daily LOW for most leaders is 8-13. If your Today group adds up to 21, you're lying to yourself.

**Weekly LOW** = total across the week. Track this over time. Your weekly capacity becomes predictable after 3-4 weeks of honest tracking.

---

## Board Groups

Your board has five groups. Items flow between them in a specific pattern.

### Inbox

Where everything lands first. New ideas, requests from others, things you captured during a meeting, items your AI assistant creates. Nothing lives here permanently. Triage your inbox at least once a day -- estimate the LOW, set a date, and move it to the right group.

### Today

What you're working on right now. This is your cockpit for the day. If it's in Today, you intend to touch it before you close your laptop tonight. Be ruthless -- if it's not happening today, it doesn't belong here.

### This Week

Committed work for this week that isn't happening today. During your morning review, pull items from This Week into Today based on your calendar and energy. At the end of each day, anything unfinished from Today either stays (if you'll get to it tomorrow) or moves back to This Week.

### Hold for Sync Up

Completed items waiting for the weekly velocity count. When you finish something, mark it Done and move it here. It stays until your weekly wrap, when you tally your velocity (completed pulses, total LOW, quality of work). After counting, items move to Done.

This group is sacred. Don't skip the velocity count. Don't move things to Done without logging them. The data tells you how much you actually accomplish in a week -- and that number is always lower than you think.

### Done

The archive. Items that have been completed AND counted in velocity. You can review Done items for patterns, but day-to-day you don't look here.

---

## Pulse Naming Convention

The item title IS the next action. Not the project name. Not a vague description. The next physical action you need to take.

**Format:** `Next action - Project/Topic`

Good examples:
- "Review Amanda's sales script draft - Smart Move System"
- "Schedule branch visit with Houston team - Branch Visits"
- "Reply to Rob Lynch email re: coaching intro - Scaling Up"

Bad examples:
- "Smart Move System" (that's a project, not an action)
- "Marketing stuff" (what stuff? what's the action?)
- "Follow up" (with whom? about what?)

When you finish a pulse, the title should still make sense as a record of what was done. "Review Amanda's sales script draft" tells you exactly what happened. "Marketing stuff" tells you nothing.

---

## Status Flow

Items move through these statuses:

1. **Blank/Not Started** -- In Inbox or This Week, hasn't been touched
2. **Working on it** -- Actively in progress today
3. **Stuck** -- Blocked by someone or something external. Add a note explaining what's blocking it.
4. **Done** -- Completed. Move to Hold for Sync Up.
5. **Waiting for reply** -- You did your part, ball is in someone else's court. Useful for delegation tracking.

The critical transition is Working on it to Done. That's where velocity is earned.

---

## Priority Levels

| Priority | Meaning | Typical Source |
|----------|---------|----------------|
| Critical | Tied to a quarterly Critical Number. Failure here = Red on the scorecard. | Your top 1-2 quarterly goals |
| High | Important quarterly work but not a Critical Number. | Goals 3-6 on your scorecard |
| Medium | Valuable but won't make or break the quarter. | Supporting projects, one-off requests |
| Low | Nice to have. Do it if there's capacity. | Backlog items, research, exploration |
| Meeting | Not a task -- it's meeting prep, a meeting itself, or post-meeting follow-up. | Calendar-driven |

During triage, priority determines what gets pulled into Today first. If your Today group is full of Medium items and your Critical Number goal is behind, something is wrong.

---

## Velocity Tracking

Every week (typically during your Friday or Monday wrap), count your completed work:

- **Completed pulses:** How many items moved through Hold for Sync Up this week?
- **Total LOW:** Sum of the LOW values on those completed items.
- **QG (Quality Goal) value:** Sum of LOW only on items tagged High or Critical priority.
- **QG%:** QG / Total LOW. This tells you what percentage of your effort went toward things that actually matter.

A healthy QG% is above 60%. If you're completing 40 LOW points a week but only 15 of them are High/Critical, you're busy but not productive on what counts.

Track velocity over time. After a month, you'll know your real weekly capacity. This is powerful -- it turns "I don't have time" into "I have 35 LOW points this week, and this project needs 13 of them. What am I dropping?"

---

## Pulse Lifecycle

Here's how an item moves from idea to archived:

1. **Capture** -- Something comes in (meeting note, email, idea, delegation). Create a pulse in Inbox. Name it as the next action.

2. **Triage** -- During your daily review, look at Inbox items. For each one:
   - Estimate the LOW (how much effort?)
   - Set a priority (how important?)
   - Set a due date (when should this happen?)
   - Assign the project/topic column
   - Move to Today (doing it now), This Week (doing it this week), or a future date

3. **Work** -- Pull items into Today. Set status to Working on it. Do the work.

4. **Complete** -- Mark Done. Add a brief update note if the outcome matters (decisions made, links to output, etc.). Move to Hold for Sync Up.

5. **Count** -- During weekly velocity wrap, tally all items in Hold for Sync Up. Log the numbers. Move items to Done.

6. **Archive** -- Done items accumulate. Periodically review for patterns. They're your receipts.

---

## Search Before Create

This is a hard rule, and the single most common mistake when working with an AI assistant.

**Before creating any new pulse, search for an existing one on the same topic.**

Why? Because duplicate pulses create confusion. You end up with two items tracking the same project, updates split between them, and no single source of truth. It's especially bad when your AI assistant creates pulses -- it doesn't always remember what already exists unless you enforce the search-first habit.

The search takes 10 seconds. The cleanup from duplicates takes much longer.

When searching, check:
- The board where the item would naturally live
- All groups (including Done -- sometimes you need to reopen something)
- Variations in naming (the pulse might not use the exact words you're thinking of)

If a matching pulse exists, update it. Add a new update note, change the status, adjust the date. Don't create a second one.

---

## Putting It Together

The daily rhythm looks like this:

**Morning (5-10 minutes):**
1. Scan Inbox -- triage new items
2. Review Today -- is this realistic given your calendar?
3. Pull from This Week if Today is light
4. Push from Today to This Week if you're overloaded

**During the day:**
- Work from Today group
- Capture new items to Inbox (don't triage mid-flow)
- Update statuses as you go

**End of day (5 minutes):**
1. Mark completed items Done, move to Hold for Sync Up
2. Anything unfinished in Today -- stays or moves back to This Week
3. Quick scan of tomorrow's calendar to see if you need to adjust

**Weekly wrap:**
1. Count velocity from Hold for Sync Up
2. Move counted items to Done
3. Review This Week -- anything that slipped?
4. Look ahead at next week's calendar and commitments
5. Pull items forward, push items back, adjust dates

This system works because it's honest. You can't pretend you'll do 21 LOW points in a day when your calendar has 4 hours of meetings. You can't claim you're making progress on Critical goals when your QG% is 30%. The board tells the truth.
