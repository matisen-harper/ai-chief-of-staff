# Tip 001: Don't Overload a Single Skill With Too Many Steps

**Tags:** skill design, /gm, meeting prep, separation of concerns

---

## The Problem

When a skill tries to do too much, the embedded tasks compete for attention. The ones in the middle get rushed.

This is especially true for LLM-driven workflows. Unlike code, where each function runs with equal precision regardless of how many others surround it, an AI agent has a finite attention budget per invocation. Pack too many complex steps into one skill and the agent starts cutting corners — wrong formats, missing data, skipped sub-rules. Not because it can't do the work, but because it's juggling too many instructions at once.

The symptoms:
- Output quality degrades on steps 3-5 of a 7-step skill
- The agent skips sub-rules it followed perfectly when run in isolation
- You find yourself re-running parts of a skill manually after it finishes
- Format compliance drops below 50% on complex embedded steps

## The Fix

If a step inside a skill is complex enough to have its own format rules, its own data gathering, and its own output — it should be its own skill invocation. The parent skill should prompt the user to trigger it, not try to do it inline.

This doesn't mean every skill should be one step. Simple, linear steps that share context work great together (e.g., "pull board data" followed by "present as a table"). The test is whether a step has independent complexity — its own template, its own rules, its own failure modes.

## Real Example

Einstein's `/gm` (morning briefing) originally had huddle/meeting prep embedded as Step 1.5. The /gm skill was already doing:

1. Pull board state (Today, This Week, Hold for Sync Up)
2. Pull calendar
3. Triage Monday.com notifications
4. Scan Slack drop zone
5. Refresh goals dashboard
6. Present the briefing
7. Execute board changes

Meeting prep was wedged in after Step 1, competing with all of the above for the agent's attention. Results:

- **~70% failure rate** on meeting prep format
- Wrong section order (Praise before Notes, missing Discuss items)
- Duplicate content pulled from board AND calendar
- Praise items for non-Roundtable members (violating a hard rule)

The fix: remove meeting prep from /gm entirely. At the end of /gm, the agent now says: "You have 3 meetings today. Want me to run /meeting-prep for any of these?" The user triggers each prep as a standalone invocation.

Same data. Same template. Same agent. But with full attention instead of being sandwiched between other steps. Format compliance went from ~30% to ~95% overnight.

## Rule of Thumb

**If a step has more than 3 sub-rules or its own template, it's a separate skill.**

Ask yourself:
- Does this step have its own output format?
- Does this step require its own data gathering (beyond what the parent skill already pulled)?
- Could this step fail independently of the others?
- Would I ever want to run just this step without the rest?

If you answer yes to 2 or more, break it out. The parent skill becomes a dispatcher that prompts for the next action, not a monolith that tries to do everything.

## Broader Principle

This is the AI equivalent of the Unix philosophy: do one thing well. A `/gm` that does board triage brilliantly and then hands off to `/meeting-prep` for focused prep work will outperform a `/gm` that tries to be both. Every time.
