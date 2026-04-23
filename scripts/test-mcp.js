/**
 * test-mcp.js - Verify MCP server connectivity
 */

const { Client } = require("@modelcontextprotocol/sdk/client/index.js");
const { StdioClientTransport } = require("@modelcontextprotocol/sdk/client/stdio.js");

async function main() {
  console.log("Connect to GitHub MCP server...");

  const token = process.env.GITHUB_PERSONAL_ACCESS_TOKEN;
  if (!token) {
    console.error("Error: GITHUB_PERSONAL_ACCESS_TOKEN is not set.");
    process.exit(1);
  }

  const transport = new StdioClientTransport({
    command: "npx",
    args: ["-y", "@modelcontextprotocol/server-github"],
    env: {
      ...process.env,
      GITHUB_PERSONAL_ACCESS_TOKEN: token,
    },
  });

  const client = new Client(
    {
      name: "mcp-test-client",
      version: "1.0.0",
    },
    {
      capabilities: {},
    }
  );

  try {
    await client.connect(transport);
    console.log("Successfully connected to GitHub MCP server!");

    console.log("\nListing available tools:");
    const tools = await client.listTools();
    tools.tools.forEach((tool) => {
      console.log(`- ${tool.name}: ${tool.description}`);
    });

    await transport.close();
    process.exit(0);
  } catch (error) {
    console.error("Failed to connect to MCP server:", error);
    process.exit(1);
  }
}

main();
