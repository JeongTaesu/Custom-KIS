# KIS Open Trading Codex Plugin Marketplace

This repository packages the existing Korea Investment Securities Open Trading API MCP servers as Codex plugins.

It contains two plugins:

| Plugin | Purpose |
|---|---|
| `kis-code-assistant-mcp` | Search KIS Open API metadata and generate Python sample code. |
| `kis-trading-mcp` | Expose KIS Open API MCP tools for market data/account/trading workflows. |

## Requirements

- Codex app or Codex CLI
- `uv` installed and available on `PATH`
- Python version compatible with each MCP server
  - `kis-code-assistant-mcp`: Python >= 3.12
  - `kis-trading-mcp`: Python >= 3.11

## Install Codex CLI

### Windows PowerShell

```powershell
powershell -ExecutionPolicy ByPass -c "irm https://chatgpt.com/codex/install.ps1 | iex"
```

### macOS / Linux

```bash
curl -fsSL https://chatgpt.com/codex/install.sh | sh
```

## Install uv

### Windows

```powershell
winget install --id=astral-sh.uv -e
```

### macOS

```bash
brew install uv
```

## Add this marketplace to Codex

Replace `JeongTaesu/Custom-MCP` with your GitHub repository if you publish this package under another repo.

```bash
codex plugin marketplace add JeongTaesu/Custom-MCP --ref main
```

The marketplace name is:

```text
kis-open-trading-local
```

## Open plugin install screens

### macOS

```bash
open 'codex://plugins/install/kis-code-assistant-mcp?marketplace=kis-open-trading-local'
open 'codex://plugins/install/kis-trading-mcp?marketplace=kis-open-trading-local'
```

### Windows PowerShell

```powershell
Start-Process "codex://plugins/install/kis-code-assistant-mcp?marketplace=kis-open-trading-local"
Start-Process "codex://plugins/install/kis-trading-mcp?marketplace=kis-open-trading-local"
```

### Windows cmd

```cmd
start "" "codex://plugins/install/kis-code-assistant-mcp?marketplace=kis-open-trading-local"
start "" "codex://plugins/install/kis-trading-mcp?marketplace=kis-open-trading-local"
```

## CLI install alternative

```bash
codex plugin add kis-code-assistant-mcp --marketplace kis-open-trading-local
codex plugin add kis-trading-mcp --marketplace kis-open-trading-local
```

## How it runs

Both plugins use local STDIO MCP mode.

Codex reads each plugin's `.mcp.json` and starts the MCP server on the user's machine:

```text
Codex app/CLI
  -> uv
     -> Python
        -> server.py
           -> FastMCP stdio server
```

No HTTP port is opened for the default Codex plugin mode.

## KIS Code Assistant MCP

Plugin folder:

```text
plugins/kis-code-assistant-mcp
```

Runtime command used by Codex:

```bash
uv run server.py --stdio
```

Test manually:

```bash
cd plugins/kis-code-assistant-mcp
uv run server.py --stdio
```

## KIS Trading MCP

Plugin folder:

```text
plugins/kis-trading-mcp
```

Runtime command used by Codex:

```bash
ENV=codex uv run server.py
```

On Windows PowerShell:

```powershell
$env:ENV="codex"
uv run server.py
```

The plugin includes `.env.codex` with `MCP_TYPE=stdio` so Codex can run it as a local stdio MCP server.

### Credentials

Do not commit real KIS credentials. Set them as user/system environment variables if needed:

```text
KIS_APP_KEY
KIS_APP_SECRET
KIS_PAPER_APP_KEY
KIS_PAPER_APP_SECRET
KIS_HTS_ID
KIS_ACCT_STOCK
KIS_ACCT_FUTURE
KIS_PAPER_STOCK
KIS_PAPER_FUTURE
KIS_PROD_TYPE
```

## Verify installation

```bash
codex plugin marketplace list
codex plugin list --available
codex plugin list
```

Inside Codex:

```text
/plugins
/mcp
```

Try:

```text
@kis-code-assistant-mcp 한국투자증권 API로 삼성전자 현재가 조회 Python 샘플코드를 만들어줘.
```

or:

```text
@kis-trading-mcp 삼성전자 현재가 조회해줘.
```

## Repository layout

```text
.agents/plugins/marketplace.json
marketplace.json
plugins/
  kis-code-assistant-mcp/
    .codex-plugin/plugin.json
    .mcp.json
    server.py
    pyproject.toml
    data.csv
    src/
    skills/
  kis-trading-mcp/
    .codex-plugin/plugin.json
    .mcp.json
    .env.codex
    server.py
    pyproject.toml
    configs/
    model/
    module/
    tools/
    skills/
```
