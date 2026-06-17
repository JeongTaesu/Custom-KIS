# KIS Trading MCP Skill

Use this skill when the user asks to query Korea Investment Securities market data, account data, order status, or other KIS Open API functions through the MCP tools.

## Workflow

1. Identify whether the request is data lookup, account/balance, order/trading, authentication, or realtime/websocket.
2. Use the relevant KIS Trading MCP tool instead of guessing the API call shape.
3. For requests that may place orders or affect real accounts, ask for explicit confirmation before executing any trading/order tool.
4. For live credentials, rely on the user's local environment variables or KIS config file; never ask the user to paste secrets into a public repository.
5. Clearly distinguish live, paper/demo, and read-only market data calls.

## Safety

- Do not execute real buy/sell orders without explicit user confirmation.
- Do not store API keys, app secrets, account numbers, or HTS IDs in plugin files.
