# MCP Server Setup Guide

MCP (Model Context Protocol) servers are what give Claude access to your actual tools -- your project boards, calendar, Slack, email, and files. Without them, Claude is just a chatbot. With them, it becomes a chief of staff that can see your world.

This guide walks through each server in order of impact. You don't need all of them. Start with one, get comfortable, then add more.

**Prerequisites:**
- Claude Code installed (or Claude Desktop with MCP support)
- A terminal app (Terminal on Mac, or iTerm2)
- Node.js installed (if you don't have it: open Terminal, run `brew install node`. If `brew` isn't found, install Homebrew first from https://brew.sh)

**Where config lives:**
- Environment variables go in `~/.zshrc` (Mac) or `~/.bashrc` (Linux)
- MCP server config goes in `.mcp.json` in your project folder

---

## 1. Monday.com

The easiest to set up and probably the highest-impact connection. This gives Claude read/write access to your boards.

### Steps

1. Log into Monday.com
2. Click your profile picture (bottom-left) and go to **Developers**
3. Click **My Access Tokens** in the left sidebar
4. Click **Show** to reveal your token, then copy it
5. Open Terminal and run:
   ```
   echo 'export MONDAY_TOKEN="paste-your-token-here"' >> ~/.zshrc
   source ~/.zshrc
   ```
6. Open your project's `.mcp.json` file (create it if it doesn't exist) and add:
   ```json
   {
     "mcpServers": {
       "monday": {
         "type": "http",
         "url": "https://mcp.monday.com/mcp",
         "headers": {
           "Authorization": "Bearer ${MONDAY_TOKEN}"
         }
       }
     }
   }
   ```
7. Restart Claude Code (close and reopen, or run `claude` again in your project folder)

### Test it

Ask Claude: "What boards do I have on Monday.com?"

You should see Claude call a Monday.com tool and return a list of your boards with their IDs. If it works, you're connected.

---

## 2. Google Calendar

This lets Claude see your schedule, check for conflicts, and prep you for meetings.

### Steps

1. Go to https://console.cloud.google.com
2. Create a new project (call it something like "AI Assistant MCP")
3. In the left sidebar, go to **APIs & Services** then **Library**
4. Search for "Google Calendar API" and click **Enable**
5. Go to **APIs & Services** then **Credentials**
6. Click **Create Credentials** and choose **OAuth client ID**
7. If prompted to configure a consent screen, choose **External**, fill in the app name (anything -- "My MCP" is fine), add your email, and save
8. Back on Create Credentials: for Application Type, choose **Desktop app** (not Web application -- this is important)
9. Click Create, then **Download JSON**
10. Create a folder for the credentials:
    ```
    mkdir -p ~/.google-calendar-mcp
    ```
11. Move the downloaded JSON file into that folder:
    ```
    mv ~/Downloads/client_secret_*.json ~/.google-calendar-mcp/credentials.json
    ```
12. Install the Google Calendar MCP server. The exact package depends on which one you use -- a common one:
    ```
    npm install -g @anthropic/google-calendar-mcp
    ```
13. Add to your `.mcp.json`:
    ```json
    {
      "mcpServers": {
        "google-calendar": {
          "command": "npx",
          "args": ["-y", "@anthropic/google-calendar-mcp"],
          "env": {
            "CREDENTIALS_PATH": "~/.google-calendar-mcp/credentials.json"
          }
        }
      }
    }
    ```
14. Restart Claude Code. The first time Claude tries to use the calendar, a browser window will pop up asking you to authorize. Sign in with your Google account and click Allow.

### What you should see

A browser opens, you log in, you see "This app wants to access your Google Calendar," you click Allow, the browser says something like "Authorization successful, you can close this tab."

### Test it

Ask Claude: "What's on my calendar today?"

You should see your appointments listed with times, titles, and attendees.

---

## 3. Slack

This lets Claude read channels, post messages (with your approval), and monitor conversations.

### Steps

1. Go to https://api.slack.com/apps and click **Create New App**
2. Choose **From scratch**, name it (e.g., "AI Chief of Staff"), and select your workspace
3. In the left sidebar, click **OAuth & Permissions**
4. Scroll down to **Bot Token Scopes** and add these scopes:
   - `channels:history` (read messages in public channels)
   - `channels:read` (list channels)
   - `chat:write` (post messages)
   - `users:read` (look up user info)
   - `files:read` (access shared files)
   - Optional: `groups:history` and `groups:read` if you need private channels
5. Scroll back up and click **Install to Workspace**, then **Allow**
6. Copy the **Bot User OAuth Token** (starts with `xoxb-`)
7. You also need your Team ID. In Slack, click your workspace name (top-left), go to **Settings & Administration** then **Workspace settings**. The URL will contain your team ID (starts with `T`)
8. Add both to your shell config:
   ```
   echo 'export SLACK_BOT_TOKEN="xoxb-your-token-here"' >> ~/.zshrc
   echo 'export SLACK_TEAM_ID="T-your-team-id"' >> ~/.zshrc
   source ~/.zshrc
   ```
9. Add to your `.mcp.json`:
   ```json
   {
     "mcpServers": {
       "slack": {
         "command": "npx",
         "args": ["-y", "@anthropic/slack-mcp"],
         "env": {
           "SLACK_BOT_TOKEN": "${SLACK_BOT_TOKEN}",
           "SLACK_TEAM_ID": "${SLACK_TEAM_ID}"
         }
       }
     }
   }
   ```
10. Restart Claude Code
11. Important: invite your bot to any channels you want it to read. In Slack, go to the channel, type `/invite @AI Chief of Staff` (or whatever you named it)

### Test it

Ask Claude: "List my Slack channels."

You should see a list of channels the bot has been invited to.

---

## 4. Gmail

This lets Claude search your inbox, read emails, and draft responses.

### What you need

1. **The `gcp-oauth.keys.json` file.** This is the Google Cloud OAuth app registration. Your admin (Cameron) provides this — it's the same file for everyone in the `@einsteinmoving.com` organization. If you're setting up on your own, you'll need to create a Google Cloud project with the Gmail API enabled and generate Desktop app OAuth credentials (see Option B below).

2. **The Gmail MCP config** in your `.mcp.json`.

3. **One terminal command** to complete the OAuth flow (one-time only).

### Steps (recommended — autoauth package)

**Step 1: Place the keys file.**

Your admin should have provided `gcp-oauth.keys.json` as part of your onboarding package. Put it here:

- **Mac:** `~/.gmail-mcp/gcp-oauth.keys.json`
- **Windows:** `C:\Users\YOUR_USERNAME\.gmail-mcp\gcp-oauth.keys.json`

If the `.gmail-mcp` folder doesn't exist, create it. Your AI can do this for you — just ask: "Create the folder `~/.gmail-mcp/` and save this file there" and paste the contents.

**Step 2: Add the config to `.mcp.json`.**

Add this inside the `mcpServers` object:
```json
"gmail": {
  "command": "npx",
  "args": ["-y", "@gongrzhe/server-gmail-autoauth-mcp"]
}
```

**Step 3: Complete the OAuth flow (one-time only).**

This step requires opening a terminal. You only do this once — after the token is saved, Gmail works automatically on every future session.

<details>
<summary><b>Mac users: How to open Terminal</b></summary>

1. Press **Cmd + Space** to open Spotlight
2. Type **Terminal** and hit Enter
3. A black/white window with a text cursor appears — that's your terminal
4. Copy-paste this command and hit Enter:
   ```
   npx @gongrzhe/server-gmail-autoauth-mcp
   ```
5. A browser window should open automatically. Sign in with your `@einsteinmoving.com` Google account and click **Allow**
6. Go back to the terminal — you should see a success message. You can close the terminal window now.

If the browser doesn't open automatically, look for a URL printed in the terminal. Copy it and paste it into your browser manually.
</details>

<details>
<summary><b>Windows users: How to open PowerShell</b></summary>

1. Click the **Start menu** (Windows icon, bottom-left)
2. Type **PowerShell** and click **Windows PowerShell** (the blue icon)
3. A blue window with a text cursor appears — that's your terminal
4. Copy-paste this command and hit Enter:
   ```
   npx @gongrzhe/server-gmail-autoauth-mcp
   ```
5. If you see "Do you want to install the following package?" — type **y** and hit Enter
6. Watch the terminal for an authorization URL. It may or may not auto-open your browser:
   - **If a browser opens:** Sign in with your `@einsteinmoving.com` Google account and click **Allow**
   - **If no browser opens:** Look for a URL printed in the terminal (starts with `https://accounts.google.com/...`). Copy it and paste it into Chrome manually. Then authorize.
7. Go back to PowerShell — you should see a success message. You can close the window now.

**Troubleshooting:** If you see `npx: command not found`, Node.js isn't installed. Download it from https://nodejs.org (choose the LTS version), install it, then close and reopen PowerShell and try again.
</details>

**Step 4: Restart Claude Code.**

Close and reopen the desktop app. Gmail should now be fully authenticated.

### Option B: Manual credentials (if you don't have the keys file)

If your admin didn't provide `gcp-oauth.keys.json`, you can create your own:

1. Go to https://console.cloud.google.com
2. Create a new project (or reuse the one from Calendar setup)
3. Go to **APIs & Services** then **Library**, search for "Gmail API" and click **Enable**
4. Go to **APIs & Services** then **Credentials**
5. Click **Create Credentials** > **OAuth client ID** > choose **Desktop app**
6. Download the JSON file and save it as `~/.gmail-mcp/gcp-oauth.keys.json`
7. Follow Steps 2-4 above

### Test it

Ask Claude: "Search my inbox for emails from [someone you know] in the last week."

You should see matching emails with subject, sender, date, and a snippet of content.

---

## 5. Google Drive

This lets Claude read, search, and upload files in your Drive.

### Steps

1. Same Google Cloud project
2. Go to **APIs & Services** then **Library**
3. Search for "Google Drive API" and click **Enable**
4. Same OAuth credential works
5. Install the Drive MCP server:
   ```
   npm install -g @anthropic/google-drive-mcp
   ```
6. Add to your `.mcp.json`:
   ```json
   {
     "mcpServers": {
       "google-drive": {
         "command": "npx",
         "args": ["-y", "@anthropic/google-drive-mcp"],
         "env": {
           "CREDENTIALS_PATH": "~/.google-calendar-mcp/credentials.json"
         }
       }
     }
   }
   ```
7. Restart Claude Code, authorize when prompted.

### Test it

Ask Claude: "List the files in my Google Drive root folder."

---

## Troubleshooting

### "npx: command not found"

Node.js isn't installed. Fix it:
```
brew install node
```
If `brew` isn't found either, install Homebrew first:
```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```
Then run `brew install node` again.

### OAuth redirect error / "redirect_uri_mismatch"

You probably created **Web application** credentials instead of **Desktop app** credentials. Go back to Google Cloud Console, delete the credential, and create a new one. Make sure you select "Desktop app" as the application type.

### "Token has been expired or revoked"

Delete the stored token file and re-authenticate. The token file location depends on the MCP server, but it's usually in the same directory as your credentials:
```
rm ~/.google-calendar-mcp/token.json
```
Then restart Claude Code and it will prompt you to authorize again.

### MCP server not showing up in Claude

Make sure your `.mcp.json` is in the project folder where you're running Claude Code (not in your home directory, unless you want it global). Also make sure the JSON is valid -- a missing comma or bracket will silently break it.

To validate your JSON:
```
cat .mcp.json | python3 -m json.tool
```
If it prints the formatted JSON, it's valid. If it prints an error, fix the syntax.

### Monday.com returns "Not Authenticated"

Your token might have expired or been regenerated. Go back to Monday.com > Developers > My Access Tokens, copy a fresh token, and update your `~/.zshrc`. Then run `source ~/.zshrc` and restart Claude.

### Claude says "I don't have access to that tool"

The MCP server might not have started properly. Try restarting Claude Code completely (not just a new conversation -- close the terminal and reopen). Check that your `.mcp.json` has no syntax errors.

---

## Pre-built Configs for Onboarding

When onboarding a new user (especially Tier B / non-technical), the admin should pre-build a `.mcp.json` with **all five servers** configured. Don't leave any out — missing connections become onboarding gaps that are harder to fix after the fact.

**Checklist for every pre-built config:**

- [ ] Monday.com — token inlined (not `${VARIABLE}`)
- [ ] Google Calendar — npx with autoauth or credentials path
- [ ] Slack — bot token and team ID inlined
- [ ] Gmail — use the autoauth package (`@gongrzhe/server-gmail-autoauth-mcp`)
- [ ] Google Drive — npx with autoauth or credentials path

**Desktop app users (Windows or Mac):** All tokens MUST be literal values in the file. The desktop app does not source shell config files (`.zshrc`, `.bashrc`), so `${VARIABLE}` references silently resolve to empty strings. This is the #1 onboarding failure mode.

**File naming:** Save pre-built configs as `[name]-mcp-ready.json` (e.g., `paul-mcp-ready.json`). Add `*-mcp-ready.json` to your workspace `.gitignore` so tokens never get committed.

---

## Recommended Order

Don't try to set up all five at once. Here's the progression that works best:

1. **Week 1:** Monday.com (10 minutes to set up, immediate value)
2. **Week 1:** Google Calendar (15-20 minutes, enables morning briefings)
3. **Week 2:** Slack (15 minutes, enables notification triage)
4. **Week 2:** Gmail and Google Drive (10 minutes each with autoauth)

Each new connection makes the system smarter because Claude can cross-reference data. Calendar + Monday.com means Claude can prep you for meetings by pulling relevant board context. Slack + Monday.com means Claude can flag when a conversation needs a pulse created.
