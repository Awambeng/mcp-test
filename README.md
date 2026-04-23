# MCP Test Repository

This repository is used for testing the GitHub MCP server and demonstrating secure configuration practices.

## 🚀 Quick Start

1. **Clone the repository**:
   ```bash
   git clone https://github.com/Awambeng/mcp-test.git
   cd mcp-test
   ```

2. **Run the Setup Script**:
   Use our secure setup tool to configure your environment variables:
   ```bash
   ./scripts/setup-mcp.sh
   ```
   *Follow the prompts to enter your GitHub token or fetch it from Bitwarden.*

3. **Verify Connectivity**:
   Ensure your MCP server is reachable:
   ```bash
   npm install @modelcontextprotocol/sdk
   node scripts/test-mcp.js
   ```

## 🛠 Automation Tools

- **[setup-mcp.sh](scripts/setup-mcp.sh)**: Interactive script for secure PAT management.
- **[test-mcp.js](scripts/test-mcp.js)**: SDK-based connectivity validator.

## 🛡 Security First

Check out [SECURITY_SETUP.md](SECURITY_SETUP.md) for detailed best practices on protecting your MCP credentials.

## 🤖 CI/CD

We use GitHub Actions to maintain documentation quality. See our [lint workflow](.github/workflows/lint.yml) for details.
