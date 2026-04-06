# Permissions Setup: Stop the "Allow" Prompts

Claude Code asks permission before every action by default -- shell commands, web searches, reading files, posting to Monday.com, sending Slack messages. All of it. This is safe but painful. After your first session you will have clicked "Allow" hundreds of times.

This guide sets up a permissions file that pre-approves categories of actions so your Chief of Staff can actually work.

---

## The file

Create this file in your workspace:

```
<your-workspace>/.claude/settings.local.json
```

For example, if your workspace is at `~/Desktop/My-Projects`:

```
~/Desktop/My-Projects/.claude/settings.local.json
```

This file is gitignored by default -- it stays on your machine, never gets pushed to a shared repo. Each person gets their own copy.

---

## Starter template (recommended)

Copy this exactly:

```json
{
  "permissions": {
    "allow": [
      "Bash(*)",
      "WebFetch",
      "WebSearch",
      "Read",
      "Edit",
      "Write",
      "Glob",
      "mcp__monday__*",
      "mcp__slack__*",
      "mcp__gmail__*",
      "mcp__google-drive__*",
      "mcp__google-calendar__*",
      "mcp__openai-image__*",
      "mcp__playwright__*"
    ],
    "deny": [
      "Bash(rm -rf /)",
      "Bash(sudo *)"
    ]
  },
  "enableAllProjectMcpServers": true
}
```

After creating this file, restart Claude Code. The Allow prompts will stop for everything covered by the allow list.

---

## What each rule does

### Allow rules (pre-approved actions)

| Rule | What it covers |
|------|---------------|
| `Bash(*)` | All shell commands -- file operations, git, npm, scripts, etc. |
| `WebFetch` | Fetching any website for research |
| `WebSearch` | Web searches |
| `Read` | Reading any file on the machine |
| `Edit` | Editing existing files |
| `Write` | Creating new files |
| `Glob` | Finding files by name patterns |
| `mcp__monday__*` | All Monday.com operations (boards, pulses, updates, notifications) |
| `mcp__slack__*` | All Slack operations (messages, channels, threads) |
| `mcp__gmail__*` | All Gmail operations (read, search, draft, send) |
| `mcp__google-drive__*` | All Google Drive operations (docs, sheets, slides, files) |
| `mcp__google-calendar__*` | All Google Calendar operations (events, scheduling) |
| `mcp__openai-image__*` | AI image generation |
| `mcp__playwright__*` | Browser automation (screenshots, navigation, interaction) |

### Deny rules (hard blocks)

| Rule | Why |
|------|-----|
| `Bash(rm -rf /)` | Never delete the entire filesystem |
| `Bash(sudo *)` | Never run commands as admin/root |

Deny rules override allow rules. Even with `Bash(*)` allowed, `sudo` commands will still be blocked.

---

## Customizing for your role

**Remove what you don't use.** If you don't have Gmail connected, drop `mcp__gmail__*`. If you don't use Playwright, drop `mcp__playwright__*`. Fewer rules = clearer boundaries.

**Add deny rules for things you want gated.** For example, if you want Claude to always ask before sending Slack messages:

```json
"deny": [
  "Bash(rm -rf /)",
  "Bash(sudo *)",
  "mcp__slack__slack_post_message"
]
```

This keeps all other Slack operations (reading channels, getting history) auto-approved while requiring your OK before actually posting.

**Common deny rules by comfort level:**

| If you want to gate... | Add this deny rule |
|------------------------|-------------------|
| Slack posting | `mcp__slack__slack_post_message` |
| Slack thread replies | `mcp__slack__slack_reply_to_thread` |
| Gmail sending | `mcp__gmail__send_email` |
| Monday.com pulse creation | `mcp__monday__create_item` |
| File deletion | `Bash(rm *)` |

---

## Zero-prompt mode

If the starter template still feels too prompt-heavy (some MCP tools not covered by wildcards), you can go full bypass:

```json
{
  "permissions": {
    "allow": [
      "Bash(*)",
      "WebFetch",
      "WebSearch",
      "Read",
      "Edit",
      "Write",
      "Glob",
      "mcp__monday__*",
      "mcp__slack__*",
      "mcp__gmail__*",
      "mcp__google-drive__*",
      "mcp__google-calendar__*",
      "mcp__openai-image__*",
      "mcp__playwright__*"
    ],
    "deny": [
      "Bash(rm -rf /)",
      "Bash(sudo *)"
    ],
    "defaultMode": "bypassPermissions"
  },
  "enableAllProjectMcpServers": true
}
```

The `defaultMode: "bypassPermissions"` skips ALL permission checks. Deny rules still work as hard blocks. Use this once you fully trust your agent and want zero friction.

---

## Security notes

- **Never put tokens, API keys, or passwords in this file.** Those belong in environment variables (see `04-guides/mcp-setup.md`).
- **This file is gitignored by default.** Don't change that. Each person's permissions should be their own.
- **You can always add deny rules later.** If your agent does something you didn't want, add a deny rule for that specific action and it will ask next time.
