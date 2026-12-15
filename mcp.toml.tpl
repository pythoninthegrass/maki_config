[mcp.honcho]
url = "$HONCHO_MCP"
headers = { Authorization = "Bearer local", X-Honcho-Plugin = "maki", X-Honcho-Workspace-ID = "lance" }

[mcp.backlog]
command = ["backlog", "mcp", "start"]

[mcp.context7]
command = ["npx", "-y", "@upstash/context7-mcp"]
environment = { CONTEXT7_API_KEY = "${CONTEXT7_API_KEY}" }

[mcp.serena]
command = ["uvx", "--from", "git+https://github.com/oraios/serena", "serena", "start-mcp-server", "--context", "ide", "--project-from-cwd"]
