# deploy.ps1 — Copy the Openplanet plugin to the OpenplanetNext Plugins folder.
# Run from the repo root:  .\deploy.ps1
#Requires -Version 5.1

$ErrorActionPreference = 'Stop'

$PluginName = "tm-map-editor-mcp"
$PluginSrc  = Join-Path $PSScriptRoot "plugin"
$PluginDest = Join-Path $env:USERPROFILE "OpenplanetNext\Plugins\$PluginName"

Write-Host "Deploying '$PluginName' to:"
Write-Host "  $PluginDest"
Write-Host ""

# Create destination directory if it doesn't exist
New-Item -ItemType Directory -Force -Path $PluginDest | Out-Null

# Copy all plugin files, mirroring the source directory
Copy-Item -Path "$PluginSrc\*" -Destination $PluginDest -Recurse -Force

Write-Host "Done!"
Write-Host ""
Write-Host "Next steps:"
Write-Host "  1. Launch Trackmania 2020 (if not already running)"
Write-Host "  2. Open the Map Editor"
Write-Host "  3. Press F3 to open the Openplanet overlay"
Write-Host "  4. Go to Developer -> Reload plugin  (or load '$PluginName' from the list)"
Write-Host "  5. Check the Openplanet log for: '[MCP] Listening on 127.0.0.1:9000'"
