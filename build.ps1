param([string]$RuntimePath, [string]$SignerDir = $env:SIGNER_DIR)
$ErrorActionPreference = "Stop"
if (!$SignerDir) { $SignerDir = "$PSScriptRoot/../../signer" }
& "$SignerDir/rsc/dist/build.ps1" -ConsumerDir $PSScriptRoot -RuntimePath $RuntimePath
