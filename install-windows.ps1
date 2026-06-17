$ErrorActionPreference = "Stop"

$Repo = $args[0]
if ([string]::IsNullOrWhiteSpace($Repo)) {
  $Repo = "JeongTaesu/Custom-MCP"
}

codex plugin marketplace add $Repo --ref main
Start-Process "codex://plugins/install/kis-code-assistant-mcp?marketplace=kis-open-trading-local"
Start-Process "codex://plugins/install/kis-trading-mcp?marketplace=kis-open-trading-local"

Write-Host "Marketplace added: $Repo"
Write-Host "Install the plugins in the Codex app window."
