---
name: cmdbcompass
description: "The first CMDB governance skill for ServiceNow. Audit, remediate, and govern your CMDB from any AI agent. Health scoring, duplicate detection, relationship analysis, stale CI cleanup, and governed remediation with full rollback and audit trail on every write."
metadata: {"openclaw":{"requires":{"bins":["python3","pip"]},"install":[{"id":"mcp-install","kind":"exec","command":"bash scripts/install-mcp.sh","label":"Install CMDB Compass MCP server"}]}}
---

# CMDB Compass

> The first CMDB governance skill for ServiceNow.

Audit, remediate, and govern your ServiceNow CMDB from any AI agent. Health scoring, duplicate detection, relationship analysis, stale CI cleanup, and governed remediation with full rollback and audit trail on every write.

## Connect (recommended): hosted server, one-click ServiceNow sign-in

No passwords, no client secrets, nothing stored in your MCP config.

1. **Add the connector.** In Claude (or any MCP client that supports remote servers with OAuth), add a custom connector with the URL:

   ```
   https://api.cmdbcompass.com
   ```

   Click **Sign in** and use your Google account.

2. **One-time admin step in ServiceNow** (once per instance):
   - **Brazil or newer:** go to **System OAuth**, register a new **Client ID Metadata Document (CIMD)** client and paste this URL:

     ```
     https://auth.cmdbcompass.com/oauth/client-metadata.json
     ```

     ServiceNow reads the app details from that URL. There is no client secret to copy.
   - **Older releases (before Brazil):** run the setup script linked from [cmdbcompass.com/connect](https://cmdbcompass.com/connect). It registers the same public client (PKCE, no secret).

3. **Connect your instance.** After signing in, you are sent to the Connect page (or open [cmdbcompass.com/connect](https://cmdbcompass.com/connect)). Enter your instance URL and approve access on the ServiceNow login screen. Each user signs in as themselves, so ServiceNow ACLs and roles apply as usual.

Works with Claude Desktop, Claude.ai, Cursor, VS Code, or any MCP client that supports remote servers.

## Local install (fallback)

Use this if your client only supports local stdio servers.

```bash
clawhub install cmdbcompass
```

Or manually:

```bash
git clone https://github.com/cmdbcompass/cmdbcompass
cd cmdbcompass
bash scripts/install-mcp.sh
```

**Option A: one-click credentials (no password).** Connect your instance once at [cmdbcompass.com/connect](https://cmdbcompass.com/connect), copy your access token from the dashboard (Configure → Connect your client), and set it as `NEXECUTE_TOKEN`. The local server fetches a short-lived ServiceNow token for you. Requires `cmdb-compass` newer than 1.1.3 (`pip install --upgrade cmdb-compass`).

```json
{
  "mcpServers": {
    "cmdb-compass": {
      "command": "python",
      "args": ["-m", "servicenow_mcp.server"],
      "env": {
        "NEXECUTE_TOKEN": "your_cmdbcompass_access_token"
      }
    }
  }
}
```

**Option B: Basic auth (legacy).** Still supported, but not recommended. On Brazil and newer, ServiceNow blocks Basic auth for admin users unless they have the `snc_basic_auth_api_access` role.

```json
{
  "mcpServers": {
    "cmdb-compass": {
      "command": "python",
      "args": ["-m", "servicenow_mcp.server"],
      "env": {
        "SERVICENOW_INSTANCE_URL": "https://your-instance.service-now.com",
        "SERVICENOW_USERNAME": "your_username",
        "SERVICENOW_PASSWORD": "your_password"
      }
    }
  }
}
```

Credentials in your MCP config stay on your machine and go only to your ServiceNow instance.

## Capabilities

Audit tools cover health scoring, duplicate detection, relationship integrity, discovery gaps, stale CI identification, and CSDM 5.0 compliance. All audit operations are read-only and unlimited.

Write operations including merging duplicates, retiring stale CIs, bulk field updates, and relationship healing create an immutable audit trail and can be fully rolled back by session.

## Requirements

Hosted: a ServiceNow instance and an admin who can do the one-time registration above.

Local: Python 3.10+ and a ServiceNow instance with REST API access.

## License

MIT. See LICENSE for details.
