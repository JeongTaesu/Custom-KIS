# KIS Code Assistant MCP Skill

Use this skill when the user asks to generate code for Korea Investment Securities Open API, search KIS API metadata, or map a Korean natural-language trading/data request to API functions.

## Workflow

1. Classify the request category: auth, domestic_stock, domestic_bond, domestic_futureoption, overseas_stock, overseas_futureoption, elw, etfetn.
2. Call the relevant MCP search tool before writing final code.
3. Prefer exact API metadata from the MCP result over guessing function names.
4. When sample code is needed, use the MCP source-code lookup tool if available.
5. Return a complete runnable Python example and explicitly list required parameters such as stock code, market code, account number, and live/paper environment.

## Important

- Do not invent KIS endpoint names when the MCP search results are available.
- For order/trading examples, clearly separate live trading from paper/demo trading.
- Warn the user before generating code that can place real orders.
