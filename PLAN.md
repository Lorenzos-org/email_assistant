# Plan: Replace LangChain Fleet — Non-MCP Alternatives

## Context

Replace LangChain Fleet for Gmail + Calendar tools. **Preference: non-MCP first.**

User already has **Google Workspace CLI (`gws`)** installed.

---

## Tool Requirements

**Gmail (9):** read_emails, mark_as_read, get_thread, archive_email, apply_label, list_labels, create_label, draft_email, send_email

**Calendar (5):** list_events_for_date, get_event, create_event, update_event, delete_event

---

## 12 Alternatives Researched (ranked by user priority)

### 🏆 TIER 1: Skills/Plugins (1st priority)

#### 1. `WadeWarren/gws-claude-plugin` — ⭐ TOP PICK
| | |
|---|---|
| **Type** | Claude Code plugin — 92 skills |
| **Cost** | Free |
| **Auth** | `gws auth login` (OAuth) — **user already has this** |
| **Gmail** | ✅ Full — read, send, labels, archive, attachments, triage |
| **Calendar** | ✅ Full — events, agenda, create, update, delete |
| **Plus** | Drive, Docs, Sheets, Slides, Forms, Chat, Tasks, Keep, Meet, Classroom |
| **MCP** | ❌ None — uses `gws` CLI directly |
| **Install** | `claude plugin marketplace add https://github.com/WadeWarren/gws-claude-plugin && claude plugin install gws` |

**Why #1:** Uses `gws` you already have. Zero MCP. 92 skills including personas (Executive Assistant, IT Admin) and recipes (email triage, calendar management). No additional auth needed.

---

#### 2. `jrsingular/email-triage-skill`
| | |
|---|---|
| **Type** | Claude Code skill |
| **Cost** | Free |
| **Auth** | `gws auth login` — **user already has this** |
| **Gmail** | ✅ Read, classify, label, archive |
| **Calendar** | ❌ Email only |
| **MCP** | ❌ None — uses `gws` CLI directly |
| **Install** | `claude install-skill https://github.com/jrsingular/email-triage-skill` |

**Why:** Purpose-built for email triage. Classifies, labels, archives, reports. Uses `gws` directly. Conservative — when in doubt, keeps the email. Tracks stats over time.

---

#### 3. `ryanseamons/claude-daily-brief`
| | |
|---|---|
| **Type** | Claude Code skill |
| **Cost** | Free |
| **Auth** | Google App Passwords (stored in macOS Keychain) |
| **Gmail** | ✅ Read + triage via IMAP |
| **Calendar** | ✅ Read via CalDAV |
| **MCP** | ❌ None — uses IMAP + CalDAV directly |
| **Install** | Clone repo + setup |

**Why:** Morning briefing from Gmail + Calendar. Classifies emails by intent. Auto-forwards receipts. Interactive HTML output with checkboxes. No OAuth complexity — just App Passwords.

---

#### 4. `sskaye/email-triage`
| | |
|---|---|
| **Type** | Claude Code skill |
| **Cost** | Free |
| **Auth** | Google Apps Script + MCP for reads |
| **Gmail** | ✅ Read (MCP), label + archive (Apps Script) |
| **Calendar** | ✅ Via Apps Script |
| **MCP** | ⚠️ Hybrid — reads via MCP, writes via Apps Script |
| **Install** | Copy skill dir + deploy Apps Script |

**Why:** Custom rule-based triage. Uses Google Apps Script for labels/archiving (native Google, no third-party). Improvement logging for continuous learning.

---

### TIER 3: npx / Non-installs (3rd priority)

#### 5. Inbox MCP (Nylas) — `darinkishore/Inbox-MCP`
| | |
|---|---|
| **Type** | Local MCP via npx |
| **Cost** | Free (Nylas: 5 free accounts) |
| **Auth** | Nylas API key + Grant ID |
| **Gmail** | ✅ Full — read, send, labels, batch ops |
| **Calendar** | ❌ Email only |
| **MCP** | ✅ Local MCP |
| **Install** | `npx -y @smithery/cli@latest install "@darinkishore/inbox-mcp"` |

---

#### 6. `@aaronsb/google-workspace-mcp`
| | |
|---|---|
| **Type** | Local MCP via npm/npx |
| **Cost** | Free |
| **Auth** | Google OAuth (Desktop app) |
| **Gmail** | ✅ Full |
| **Calendar** | ✅ Full |
| **MCP** | ✅ Local MCP (wraps `gws` CLI) |
| **Install** | `npm install @aaronsb/google-workspace-mcp` |

---

#### 7. `@cocal/google-calendar-mcp` + `@gongrzhe/server-gmail-autoauth-mcp`
| | |
|---|---|
| **Type** | Local MCP via npx |
| **Cost** | Free |
| **Auth** | Google OAuth |
| **Gmail** | ✅ (GongRzhe — 1k stars, labels, batch ops) |
| **Calendar** | ✅ (nspady — 1k stars, multi-account, import) |
| **MCP** | ✅ Two local MCPs |
| **Install** | Two npx commands |

---

### TIER 4: CLI (4th priority)

#### 8. Google Workspace CLI (`gws`) — Already installed
| | |
|---|---|
| **Type** | CLI |
| **Cost** | Free |
| **Auth** | `gws auth login` |
| **Gmail** | ✅ Full API access |
| **Calendar** | ✅ Full API access |
| **MCP** | ❌ None |
| **Install** | Already installed |

**Why:** Direct CLI access. No wrapper. But no agent integration by itself.

---

#### 9. `taylorwilsdon/google_workspace-mcp` — CLI + MCP
| | |
|---|---|
| **Type** | Python CLI + MCP |
| **Cost** | Free |
| **Stars** | ~2,000 |
| **Auth** | Google OAuth 2.0/2.1 |
| **Gmail** | ✅ Full |
| **Calendar** | ✅ Full |
| **MCP** | ✅ Local MCP + CLI |
| **Install** | `pip install workspace-mcp` |

---

### TIER 5: MCP Remote (last priority — but user has API key)

#### 10. Rube MCP / Composio
| | |
|---|---|
| **Type** | Remote MCP (hosted) |
| **Cost** | Free — 20k calls/month |
| **Auth** | OAuth handled by Composio |
| **Gmail** | ✅ Full |
| **Calendar** | ✅ Full |
| **Plus** | 500+ apps (Slack, GitHub, Notion, etc.) |
| **MCP** | ✅ Remote MCP |
| **Install** | None — API key + endpoint URL |

**User already has API key.**

---

### NON-MCP ALTERNATIVES (Outside this platform)

#### 11. Composio Python SDK (Direct API)
| | |
|---|---|
| **Type** | Python library |
| **Cost** | Free — 20k calls/month |
| **Auth** | OAuth handled by Composio |
| **Gmail** | ✅ Full |
| **Calendar** | ✅ Full |
| **MCP** | ❌ None — direct API calls |
| **Install** | `pip install composio-core` |
| **Note** | Requires modifying agent code to call SDK directly |

---

#### 12. Google Apps Script (Hybrid approach)
| | |
|---|---|
| **Type** | Serverless Google-hosted scripts |
| **Cost** | Free (Google quota) |
| **Auth** | Built-in Google auth |
| **Gmail** | ✅ Full (labels, archive, read, send) |
| **Calendar** | ✅ Full |
| **MCP** | ❌ None — REST endpoints |
| **Note** | Deploy script at `script.google.com`, call via HTTP |

---

## Top 3 Recommendations

### 🥇 #1: `WadeWarren/gws-claude-plugin` (Skill/Plugin)

**Why:** You already have `gws` installed and authenticated. This gives you 92 skills covering Gmail, Calendar, Drive, and everything else. No MCP. No new auth. No new tools to install. Just add the plugin.

```bash
claude plugin marketplace add https://github.com/WadeWarren/gws-claude-plugin
claude plugin install gws
```

**Covers:** All 14 required tools + 78 more (Drive, Docs, Sheets, Chat, etc.)

---

### 🥈 #2: `jrsingular/email-triage-skill` (Skill) — for email specifically

**Why:** Purpose-built for exactly what your Email Assistant does — triage, classify, label, archive. Uses `gws` directly. Conservative classification. Stats tracking.

```bash
claude install-skill https://github.com/jrsingular/email-triage-skill
```

**Covers:** 9 Gmail tools. Pair with `gws-claude-plugin` for calendar.

---

### 🥉 #3: Rube MCP / Composio (Remote MCP) — fallback

**Why:** You already have the API key. Remote, zero install, 20k free calls/month. If skills/plugins don't work for your platform, this is the easiest MCP fallback.

**Covers:** All 14 tools + 500 other apps.

---

## Platform Constraint

**Important:** This agent platform's `tools.json` only supports `mcp_server_url` for tool integration. There's no native support for:
- REST endpoints
- Direct SDK calls
- CLI tools
- Skills/plugins

**What this means:**
- If the platform only supports MCP → options #6-10 work (point `mcp_server_url` to them)
- If you can modify the platform → options #1-4 (skills) or #11-12 (direct API) work
- If using Claude Code directly → options #1-4 (skills/plugins) are best

---

## Files to Modify (if using MCP option)

| File | Change |
|------|--------|
| `config.json` | `tools_url` → new MCP server URL |
| `tools.json` | `mcp_server_url` for all 14 Gmail/Calendar tools |
| `subagents/calendar-agent/tools.json` | `mcp_server_url` for 5 calendar tools |

---

---

## Implementation Status

### ✅ Done

**`config.json`** — `tools_url` changed from `https://tools.langchain.com` to `https://rube.app/mcp`

**`tools.json`** — All 14 Gmail/Calendar tools updated:
- `mcp_server_url` → `https://rube.app/mcp`
- `mcp_server_name` → `Rube`
- `name` → Composio tool names (e.g., `GMAIL_FETCH_EMAILS`, `GOOGLECALENDAR_CREATE_EVENT`)
- `display_name` → kept same (for agent compatibility)
- `interrupt_config` → updated to match new server + tool names

**`subagents/calendar-agent/tools.json`** — All 5 calendar tools updated

**`setup-credentials.sh`** — Bitwarden credential script created (supports `bw` and `bws`)

### 🔧 Needs Action

1. **Store Composio API key in Bitwarden:**
   ```bash
   # Using bw:
   bw get template item | \
     jq '.name = "COMPOSIO_API_KEY" | .login = {"username": "composio", "password": "YOUR_API_KEY"}' | \
     bw encode | bw create item

   # Or using bws:
   bws run create secret COMPOSIO_API_KEY "YOUR_API_KEY" --project-id YOUR_PROJECT_ID
   ```

2. **Unlock Bitwarden + load credentials:**
   ```bash
   eval $(./setup-credentials.sh)
   ```

3. **Connect Google account in Rube/Composio:**
   - Go to https://rube.composio.dev
   - Authenticate and connect your Gmail + Google Calendar accounts
   - This handles the OAuth flow through Composio

4. **Verify tool names** — Composio tool names used:
   | Agent Name | Composio Name |
   |------------|---------------|
   | gmail_read_emails | GMAIL_FETCH_EMAILS |
   | gmail_mark_as_read | GMAIL_BATCH_MODIFY_MESSAGES |
   | gmail_get_thread | GMAIL_FETCH_MESSAGE_BY_THREAD_ID |
   | gmail_archive_email | GMAIL_MODIFY_THREAD_LABELS |
   | gmail_apply_label | GMAIL_ADD_LABEL_TO_EMAIL |
   | gmail_list_labels | GMAIL_LIST_LABELS |
   | gmail_create_label | GMAIL_CREATE_LABEL |
   | gmail_draft_email | GMAIL_CREATE_EMAIL_DRAFT |
   | gmail_send_email | GMAIL_SEND_EMAIL |
   | google_calendar_list_events_for_date | GOOGLECALENDAR_EVENTS_LIST |
   | google_calendar_get_event | GOOGLECALENDAR_EVENTS_GET |
   | google_calendar_create_event | GOOGLECALENDAR_CREATE_EVENT |
   | google_calendar_update_event | GOOGLECALENDAR_UPDATE_EVENT |
   | google_calendar_delete_event | GOOGLECALENDAR_DELETE_EVENT |

### Not Changed
- `AGENTS.md` — no changes needed (references tools by display_name)
- `skills/email-triage/SKILL.md` — no changes needed
- `subagents/Notion-Agent/` — uses Notion MCP, unaffected
