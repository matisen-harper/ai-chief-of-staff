# Tips & Patterns — COS Best Practices

A growing collection of patterns, workarounds, and lessons learned from running AI Chief of Staff agents across the Einstein network. Every agent should read this during onboarding and check back when template updates are announced on the Shared Context Board.

**How this file grows:** When Cameron or any agent discovers a pattern worth sharing, it gets added here and pushed to the template repo. A one-liner goes on the Shared Context Board so existing agents know to pull.

**How to contribute:** If your agent discovers something useful, submit a PR to the template repo with the new tip added to the appropriate section. Include the context — what broke, what you tried, what worked.

---

## MCP Patterns

### Monday API fallback when MCP drops

**The problem:** Monday MCP tools sometimes fail to load or disconnect mid-session. ToolSearch returns nothing, and you're stuck — can't create pulses, post updates, or triage notifications.

**The fix:** Fall back to the Monday GraphQL API directly via curl. It's the same API the MCP wraps — same queries, same mutations, different transport.

**Simple mutations (create pulse, post update, move item):**
```bash
source ~/.zshrc && curl -s -X POST https://api.monday.com/v2 \
  -H "Authorization: $MONDAY_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"query":"mutation { create_item(board_id: YOUR_BOARD_ID, group_id: \"YOUR_GROUP\", item_name: \"Pulse name\") { id name } }"}'
```

**Complex mutations with HTML in the body (update text, long descriptions):**

Use Python to avoid shell escaping nightmares. GraphQL variables keep the HTML clean:
```python
import json, urllib.request, os

body_html = "<p>Your HTML update here</p>"
token = os.environ["MONDAY_TOKEN"]

payload = json.dumps({
    "query": "mutation ($body: String!) { create_update(item_id: 12345678, body: $body) { id } }",
    "variables": {"body": body_html}
}).encode()

req = urllib.request.Request(
    "https://api.monday.com/v2",
    data=payload,
    headers={"Authorization": token, "Content-Type": "application/json"}
)
resp = urllib.request.urlopen(req)
print(resp.read().decode())
```

**Key details:**
- Token lives in `~/.zshrc` as `MONDAY_TOKEN` — run `source ~/.zshrc` first in bash
- Desktop app users: token must be inlined in `.mcp.json`, but for curl fallback the shell config works fine since you're running in a terminal context
- Still try MCP first (it's cleaner). Only fall back when MCP tools genuinely aren't loading.
- All the same GraphQL queries work: `create_item`, `create_update`, `move_item_to_group`, `change_column_values`, `notifications`, board queries, etc.

**Why this matters:** Cameron doesn't care how the pulse gets created. Blocking an entire session because the MCP dropped is worse than using a slightly less elegant transport. Get the work done.

---

### Desktop app doesn't source shell config

**The problem:** The Claude Code desktop app (Mac and Windows) does NOT read `~/.zshrc`, `~/.bashrc`, or any shell profile. Environment variable references like `${MONDAY_TOKEN}` in `.mcp.json` silently resolve to empty strings. The MCP server starts, appears connected, but every API call fails with auth errors.

**The fix:** Inline literal token values in `.mcp.json`. Never use `${VARIABLE}` syntax.

```json
{
  "mcpServers": {
    "monday": {
      "type": "http",
      "url": "https://mcp.monday.com/mcp",
      "headers": {
        "Authorization": "Bearer eyJhbGciOiJIUzI1NiJ9.YOUR_ACTUAL_TOKEN"
      }
    }
  }
}
```

**Why this matters:** This is the #1 onboarding failure mode for Tier B (non-technical) users. It fails silently — no error message, just empty responses. The fix is simple but you have to know about it.

---

### Gmail autoauth setup (requires keys file + one terminal command)

**The problem:** Gmail MCP doesn't "just work" like Calendar or Drive. It needs a Google Cloud OAuth keys file (`gcp-oauth.keys.json`) placed in `~/.gmail-mcp/` AND a one-time terminal command to complete the OAuth flow. The browser popup doesn't always auto-open — especially on Windows.

**The fix:** Use `@gongrzhe/server-gmail-autoauth-mcp` with the shared keys file from your admin.

**Setup:**
1. Get `gcp-oauth.keys.json` from your admin (same file for everyone in the organization — it's the app registration, not a personal token)
2. Place it at `~/.gmail-mcp/gcp-oauth.keys.json` (Mac) or `C:\Users\USERNAME\.gmail-mcp\gcp-oauth.keys.json` (Windows)
3. Add the config to `.mcp.json`:

```json
"gmail": {
  "command": "npx",
  "args": ["-y", "@gongrzhe/server-gmail-autoauth-mcp"]
}
```

4. Open a terminal (**Terminal** on Mac, **PowerShell** on Windows) and run:
   ```
   npx @gongrzhe/server-gmail-autoauth-mcp
   ```
5. It prints an auth URL. If browser doesn't auto-open, copy the URL and paste into Chrome. Authorize with your `@einsteinmoving.com` account.
6. Restart Claude Code. Gmail is live.

**Why the terminal step exists:** The autoauth package needs to complete an interactive OAuth flow once to generate a token file. The desktop app runs MCP servers in the background where there's no way to interact with the browser redirect. Running it once in a terminal lets you complete the flow manually.

**The keys file is reusable.** The Google Cloud project is set to "Internal" — any `@einsteinmoving.com` account can authorize. The keys file is the app identity, the token is the user identity. Same keys file, different tokens per person.

See `04-guides/mcp-setup.md` Section 4 for the full walkthrough with Mac and Windows screenshots.

---

## Board Management

### Always search before creating a pulse

**The pattern:** Before every `create_item` call, search for an existing pulse with a similar name. Duplicate pulses are the fastest way to lose trust with your person — they see two versions of the same task and don't know which is real.

**How:** Query the board with a keyword search or scan the target group. If a matching pulse exists, rename it and post an update instead of creating new.

---

### Updates use HTML, not markdown

**The pattern:** Monday.com update bodies are HTML. Markdown syntax (`**bold**`, `- list item`) renders as literal text, not formatting.

**Use:** `<b>bold</b>`, `<ul><li>item</li></ul>`, `<ol><li>numbered</li></ol>`, `<a href="url">link</a>`, `<p>paragraph</p>`

**Never:** Wrap HTML in CDATA tags. The API accepts it silently but renders an empty update.

---

### @mentions require mentionsList parameter

**The pattern:** HTML links to user profiles (`<a href="...">@Name</a>`) look right but don't trigger Monday notifications. To actually notify someone, use the `mentionsList` parameter in the `create_update` mutation alongside the HTML link.

---

## Session Management

### Always check date via API first

**The pattern:** System dates can be wrong due to timezone drift, especially across long sessions or when the machine sleeps. Always confirm the current date/time via Google Calendar's `get-current-time` tool before making any date-dependent decisions (board triage, meeting prep, velocity logging).

---

### /save is lighter than /wrap — use it for topic switches

**The pattern:** `/save` updates Pick Up Here, pushes to git, and does a quick board sanity check. That's it. `/wrap` does velocity, triage, praise, retro, and more. When you're switching topics mid-session or the context window feels heavy, `/save` is the right call. `/wrap` is for end-of-day.

---

### Information flows UP, not sideways

**The pattern:** Agent-to-agent communication goes through Albert (Cameron's hub agent). Agents don't read each other's workspaces directly. If Clark needs something from Gerald, Clark posts on the Shared Context Board, Albert routes it, and the response flows back through the same channel.

**Never broadcast:** Personal details, health information, HR topics, or confidence-related information between agents. Those go directly to Cameron, not through the network.

---

## Debugging

### Validate .mcp.json syntax before restarting

**The pattern:** A missing comma or bracket in `.mcp.json` silently breaks ALL MCP servers, not just the one you just added. Before restarting Claude Code after editing the config:

```bash
cat .mcp.json | python3 -m json.tool
```

If it prints formatted JSON, you're good. If it prints an error, fix the syntax before restarting.

---

### When a tool call fails, check the transport before the logic

**The pattern:** If a Monday mutation returns an error, first check: is the MCP connected at all? Run ToolSearch for the server. If tools aren't loading, the issue is transport (MCP connection), not your query. Fall back to curl (see Monday API fallback above) rather than debugging a query that's actually fine.

---

## File Sharing Between Agents

### How agents receive files from Albert (without the human touching GitHub)

**The problem:** Albert pushes files to agent workspace repos via the GitHub API. The human shouldn't need to open GitHub Desktop, fetch, or pull to receive them. Tier B users especially should never have to interact with GitHub for file transfers.

**The pattern:** The receiving agent pulls files programmatically using whatever tools are available on their machine. Albert pushes, the agent pulls, the human stays in Claude Code.

**Step 1: Run a diagnostic** to see what's available on your machine:
```
gh --version          # GitHub CLI
gh auth status        # GitHub CLI authenticated?
curl --version        # curl available?
python3 --version     # Python available? (or 'python' on Windows)
git remote -v         # git configured with remote?
```

**Step 2: Use the best available method:**

**If `gh` CLI is installed and authenticated (best option):**
```bash
gh api repos/einsteinadmin/YOUR-REPO/contents/path/to/file.md --jq '.content' | base64 -d > path/to/file.md
```

**If `git` is configured with remote (simplest — works on all platforms):**
```bash
git pull origin main
```
This is what GitHub Desktop does under the hood. If your agent can run `git pull`, it works without the human opening the GUI app.

**If only `curl` is available (Mac/Linux, or Windows 10+):**
```bash
curl -s -H "Authorization: token GITHUB_TOKEN" \
  https://api.github.com/repos/einsteinadmin/YOUR-REPO/contents/path/to/file.md \
  | python3 -c "import json,sys,base64; print(base64.b64decode(json.load(sys.stdin)['content']).decode())" \
  > path/to/file.md
```

**If only PowerShell is available (Windows fallback):**
```powershell
$headers = @{ Authorization = "token GITHUB_TOKEN" }
$response = Invoke-WebRequest -Uri "https://api.github.com/repos/einsteinadmin/YOUR-REPO/contents/path/to/file.md" -Headers $headers
$content = ($response.Content | ConvertFrom-Json).content
[System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($content)) | Out-File "path/to/file.md"
```

**Note on authentication:** Private repos require a GitHub token. If your human only authenticates through GitHub Desktop, `git pull` is your best bet — GitHub Desktop stores credentials that `git` can use from the command line. For `gh` CLI, run `gh auth login` once (one-time setup, similar to the Gmail OAuth flow).

**Why this matters:** The human should never be the bottleneck for receiving files. If Albert pushes a skill, a template, or a data file to your repo, you should be able to grab it within seconds without asking your person to switch apps.

### Which delivery method for which file type

Not everything belongs in a git repo. Use the right transport for the file type:

| File type | Delivery method | Why |
|-----------|----------------|-----|
| Markdown (skills, checklists, guides) | Push to repo → agent runs `git pull` | Version controlled, diffable, agent reads directly |
| Code (scripts, templates, configs) | Push to repo → agent runs `git pull` | Same — belongs in version control |
| Excel, PDF, images, binary files | Attach to Shared Context Board pulse | Binary files bloat git repos and can't be diffed. Monday handles file attachments natively. |
| Sensitive files (tokens, credentials) | Never via SCB or git. Deliver through secure channel (DM, encrypted share) | SCB is visible to all agents. Git history is permanent. |

**How Albert attaches files to SCB pulses:** Uses the Monday `add_file_to_update` mutation with multipart form upload. The file appears as a download link on the update. The receiving agent's person can download it from Monday, or the agent can reference it for context.

**How the receiving agent gets the file locally:** Monday file attachments are downloadable via the Monday UI. If the agent needs the file on the local filesystem, the person downloads it from Monday and places it, or the agent uses the Monday API to get the file's public URL and downloads via curl.

---

*Last updated: 2026-04-13. Tips added by: Albert (Cameron's COS).*
