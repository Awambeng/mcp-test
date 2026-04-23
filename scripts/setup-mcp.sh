#!/bin/bash

# setup-mcp.sh - Securely set up environment variables for MCP servers

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== MCP Secure Setup Tool ===${NC}"
echo "This script helps you set up your GITHUB_PERSONAL_ACCESS_TOKEN securely."

# Check if BW is installed
if command -v bw &> /dev/null; then
    echo -e "${GREEN}[INFO] Bitwarden CLI (bw) detected.${NC}"
    read -p "Use Bitwarden to fetch your GitHub token? (y/N): " USE_BW
    if [[ $USE_BW =~ ^[Yy]$ ]]; then
        read -p "Enter Bitwarden Item Name (e.g., 'GitHub Token'): " BW_ITEM
        echo "Fetching token from Bitwarden..."
        TOKEN=$(bw get item "$BW_ITEM" | jq -r '.fields[] | select(.name=="token") | .value')
        if [[ -z "$TOKEN" || "$TOKEN" == "null" ]]; then
            TOKEN=$(bw get item "$BW_ITEM" | jq -r '.login.password')
        fi
    fi
fi

if [[ -z "$TOKEN" ]]; then
    echo -e "${BLUE}[INPUT] Please enter your GitHub Personal Access Token (PAT):${NC}"
    read -rs TOKEN
    echo ""
fi

if [[ -z "$TOKEN" ]]; then
    echo -e "${RED}[ERROR] No token provided. Exiting.${NC}"
    exit 1
fi

# Validate token (optional basic check)
echo "[INFO] Validating token permissions..."
RESPONSE=$(curl -s -H "Authorization: token $TOKEN" https://api.github.com/user)
LOGIN=$(echo "$RESPONSE" | jq -r '.login')

if [[ "$LOGIN" == "null" ]]; then
    echo -e "${RED}[ERROR] Invalid token. Please check your credentials.${NC}"
    exit 1
else
    echo -e "${GREEN}[SUCCESS] Token valid for user: $LOGIN${NC}"
fi

# Output instructions
echo -e "\n${BLUE}=== Setup Instructions ===${NC}"
echo "To use this token in your current session, run:"
echo -e "${GREEN}export GITHUB_PERSONAL_ACCESS_TOKEN=\"$TOKEN\"${NC}"
echo ""
echo "To configure your mcp_config.json safely:"
echo "--------------------------------------------------"
cat <<EOF
{
  "mcpServers": {
    "github": {
      "command": "sh",
      "args": [
        "-c",
        "GITHUB_PERSONAL_ACCESS_TOKEN=\$GITHUB_PERSONAL_ACCESS_TOKEN npx -y @modelcontextprotocol/server-github"
      ]
    }
  }
}
EOF
echo "--------------------------------------------------"
echo -e "${BLUE}Remember: Never hardcode your token in mcp_config.json!${NC}"
