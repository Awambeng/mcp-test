# Secure MCP Server Setup Guide

This guide explains how to securely configure Model Context Protocol (MCP) servers in your agent environment, focusing on protecting sensitive credentials like GitHub Personal Access Tokens (PATs).

## 1. Avoid Hardcoding Secrets
Never store your tokens directly in `mcp_config.json` or any other configuration file. Hardcoded secrets are easily leaked if you share your configuration or if the file is improperly secured.

## 2. Use Environment Variables
Pass secrets into the MCP server through environment variables. This keeps the credentials in volatile memory and out of static configuration files.

## 3. Secure Variable Expansion (Shell Wrapper)
Since many MCP hosts do not natively expand environment variables in JSON strings (e.g., `"$TOKEN"` is treated as a literal string), use a shell wrapper to perform the expansion securely.

### Recommended `mcp_config.json` Pattern
```json
{
  "mcpServers": {
    "github": {
      "command": "sh",
      "args": [
        "-c",
        "GITHUB_PERSONAL_ACCESS_TOKEN=$GITHUB_PERSONAL_ACCESS_TOKEN npx -y @modelcontextprotocol/server-github"
      ]
    }
  }
}
```

## 4. Integrate with a Secret Manager
Use a CLI-based secret manager like **Bitwarden (bw)** or **Vault** to load your variables before starting your session.
Example:
```bash
export GITHUB_PERSONAL_ACCESS_TOKEN=$(bw get item "GitHub Token" | jq -r '.fields[] | select(.name=="token") | .value')
# Then start your Antigravity/IDE session
```

## 5. Audit Your Configuration
- Periodically check `~/.gemini/antigravity/mcp_config.json` to ensure no plain-text secrets have been added.
- Ensure that the environment variables are only available to the processes that strictly need them.

---
*Created by Antigravity for Awambeng.*
