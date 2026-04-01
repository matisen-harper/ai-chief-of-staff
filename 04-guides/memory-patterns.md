# Memory Patterns Guide

Practical lessons learned from 40+ sessions running an AI Chief of Staff on top of Monday.com, Slack, Google Drive, and Claude Code. These are the gotchas that will bite you in week one if you don't know about them, and the workflow patterns that make the system actually useful.

Every section here came from a real mistake that got corrected. Save yourself the debugging.

---

## Monday.com API Gotchas

### Checklist HTML Must Use Double Quotes

Monday.com's update renderer is picky about quote style on HTML class attributes. Single quotes render blank -- no checkboxes, no interactivity.

**Correct (double quotes):**
```html
<ul class="checklist">
<li class="checklist_task" dir="auto">Item text here</li>
</ul>
```

**Wrong (single quotes -- renders blank):**
```html
<ul class='checklist'>
<li class='checklist_task' dir='auto'>Item text here</li>
</ul>
```

**Also wrong (plain text checkboxes -- not interactive):**
```html
<ul>
<li>[ ] Item text here</li>
</ul>
```

Use the `class="checklist"` format on any update that needs interactive checkboxes (meeting prep, digests, action items). Use regular `<ul>/<li>` only for FYI or non-actionable items.

### Date/Time Columns Are UTC

Monday.com's API interprets the `time` field on date columns as UTC, not your local timezone. If you set `"time":"14:30:00"` thinking it's 2:30 PM Central, it will display as 9:30 AM Central.

**Fix:** Always convert from your local timezone to UTC before setting times.
- Central Standard Time (CST): add 6 hours (UTC-6)
- Central Daylight Time (CDT, mid-March to early November): add 5 hours (UTC-5)
- Example: 2:30 PM CT during CDT = `"time":"19:30:00"`

### Use mentionsList for @mentions, Not HTML Links

When tagging people in Monday.com updates via the API, do NOT use HTML anchor links to fake mentions. They look like mentions visually but do not trigger notifications -- the tagged person never knows.

**Correct -- use the `mentionsList` parameter:**
```json
{
  "body": "Hey, check this out",
  "mentionsList": [
    {"id": "USER_ID_1", "type": "User"},
    {"id": "USER_ID_2", "type": "User"}
  ]
}
```

This triggers real Monday.com notifications and renders the full display name.

### Move Items Between Groups Directly

Monday.com automations (e.g., "when status changes to X, move to group Y") may not fire when the status change comes from the API. If your workflow depends on items moving between groups, use the direct GraphQL mutation instead:

```graphql
mutation {
  move_item_to_group(item_id: 12345678, group_id: "target_group_id") {
    id
  }
}
```

This is more reliable than changing a status column and hoping the automation triggers.

**Related:** Know your status index values. On many boards, the "blank" or default status is NOT index 0 -- it may be index 5 or index 10. Check your board's column settings to confirm which index maps to which label before writing automation logic.

### Always Search Before Creating Pulses

Before every `create_item` call, search the target board for existing pulses on the same topic. Most action items already have pulses, especially on shared leadership boards. Creating duplicates adds noise and forces manual cleanup.

If the pulse already exists, post a follow-up update on it instead of creating a new one.

### Updates Use HTML, Not Markdown

Monday.com update bodies render HTML. Markdown syntax (`**bold**`, `- list item`) will display as raw text. Use `<b>`, `<ul><li>`, `<ol><li>`, `<a href="">` instead.

---

## Meeting Workflow Patterns

### Meeting Prep Must Follow a Consistent Format

Every meeting prep should follow the same section order so you can build muscle memory during meetings. The recommended structure:

1. **My Notes** (huddle only -- populated by /wrap the night before)
2. **Praise** -- recognition opportunities
3. **Discuss / Move Along** -- topics that need attention
4. **Follow-ups** -- from the last meeting or recent activity
5. **Questions** -- things you want input on
6. **FYI** -- context you should know but don't need to act on

All actionable sections use checklist HTML so you can check items off during the meeting. FYI uses plain `<ul>` since those are informational, not actionable.

See the `meeting-prep` skill template for the full format and rules per meeting type.

### Meeting Digests Go on Pulses, Not Slack

After a meeting, the recap/digest should be posted as a Monday.com update on the meeting's tracking pulse -- not to a Slack channel. The pulse is where the historical record lives. Slack is for real-time communication.

Only post to Slack if explicitly asked. Default = pulse update.

### Recurring Meetings Need Special Handling

If a pulse represents a recurring meeting (e.g., a daily huddle that happens W/Th/F), do NOT mark it Done until the last occurrence of the week. Marking it Done mid-week triggers automations that move it out of the active flow.

After each non-final occurrence:
- Post the recap update
- Leave the status as-is
- Bump the date to the next occurrence

Mark Done only after the final occurrence of the week.

### Scan Boards Before Recommending New Pulses in Digests

During meeting digests, check existing boards for pulses that already track the action items discussed. Most leadership-level action items already have pulses. Recommending duplicates wastes everyone's time.

---

## Daily Workflow Patterns

### /gm Should Enforce Today's Date

During the morning briefing, scan all board groups for pulses with today's date that are not in the "Today" group. Move them into Today automatically. The morning briefing is the forcing function that catches these so nothing dated today gets missed.

### /wrap Must Reconstruct the Full Day

Never assume the current AI session equals the full day's work. Users regularly clear context, work across multiple terminal windows, or restart sessions throughout the day.

At the start of every /wrap:
1. Pull all pulses in Done/Hold groups that were updated today (use board activity logs, not just date filters)
2. Read the CLAUDE.md "Pick Up Here" section for earlier session summaries
3. Combine both sources into the day's results

The board state + CLAUDE.md are the source of truth for the day, not the conversation history.

### Use Board Activity Logs for Accuracy

Don't rely on filtering by date to determine what was completed today. Problems with date filtering:
- Users sometimes don't mark pulses as Done
- Pulses completed yesterday may carry today's date
- Pulses moved to Done today may have been wrapped in a prior session

Use `get_board_activity` or the Monday.com activity log to see what status changes and group moves actually happened today.

---

## Content and Writing Rules

### Status Assessments Must Be Honest

When updating goal dashboards or status reports, don't inflate statuses. If a goal is trending red, mark it red. Partial progress doesn't earn Green.

**Example:** Selling 1 of 3 trucks with less than half the quarter remaining = Red, not Green. Ordering swag but having no training calendar doesn't make a training goal Green.

Honest assessments lead to real conversations. Inflated greens hide problems until it's too late.

### Skip Granular HR Details in Digests

Don't surface individual employee HR operational items (hearings, benefits resolutions, E-Verify follow-ups) in meeting digests or follow-up prep. Those belong to the HR lead's domain.

Focus follow-ups on strategic topics: quarterly goal progress, framework decisions, hiring targets, major deadlines. Exception: if an individual situation has escalated to a strategic concern (legal risk, policy precedent, leadership impact).

### Pulse Titles in Tables, Links in Narratives

When listing pulses in a summary table (like /wrap results), use plain-text pulse titles -- not markdown links or raw URLs. Tables are for scanning at a glance.

When referencing pulses in narrative text (meeting prep, recaps), use clickable Monday.com links:
```
https://your-domain.monday.com/boards/BOARD_ID/pulses/PULSE_ID
```

### Research Links Instead of Punting

When someone drops a link (Twitter/X, article, video) for you to process, never respond with "I can't access that, review it yourself." That defeats the purpose. Instead:
1. Try fetching the URL directly
2. If blocked, web search for mirrors (Threads, Substack, LinkedIn, blogs)
3. Fetch from the mirror and deliver a full analysis
4. Frame findings in terms of current work: what's relevant, what's actionable
5. Only say "couldn't find it" after exhausting options

---

## Google Drive Patterns

### All AI-Generated Files Go in One Folder

Pick a dedicated output folder on Google Drive (e.g., "AI Output" or "Albert Output") and route ALL AI-created files there. Do not scatter files across the Drive root or into existing folder structures without asking.

Your shared Drive likely has years of organized structure. Dropping files in random locations creates confusion. One predictable folder keeps things clean.

### Shared Documents Must Be Properly Formatted

Google Docs created for sharing or collaboration must use native formatting -- not plain text that looks like a markdown file dumped into a doc. These documents represent your work to other people.

Formatting checklist:
- Use Google Doc heading styles (TITLE, HEADING_1, HEADING_2, etc.) for structure
- Bold key phrases and callouts
- Italicize suggested copy, quotes, or secondary text
- Use color sparingly for emphasis (red for warnings, blue for action items, gray for metadata)
- Keep paragraphs short with adequate white space
- This applies to any file meant to be shared -- Docs, Sheets formatting, Slides

Local working files (CLAUDE.md, markdown notes) don't need this treatment.

---

## Building Your Own Memory System

These patterns came from corrections made over dozens of sessions. Your system will develop its own. Here's how to make it work:

1. **Correct immediately.** When the AI does something wrong, tell it what happened and what should have happened instead. Be specific.
2. **Store corrections as memory files.** Each correction becomes a small markdown file with the rule, the "why," and "how to apply." The AI reads these at the start of every session.
3. **Organize by category.** Name files descriptively: `feedback_monday_checklist_format.md`, `feedback_wrap_full_day.md`. The naming convention helps you find and prune them later.
4. **Review periodically.** After 20-30 memories accumulate, review for conflicts or outdated rules. Prune anything that's no longer relevant.
5. **The payoff is cumulative.** By session 10, the AI stops making mistakes you've already corrected. By session 20, it's anticipating patterns you haven't explicitly taught.

The memory system is what turns a chatbot into a chief of staff. Invest in it early.
