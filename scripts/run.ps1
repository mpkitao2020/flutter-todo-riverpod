# 指定した flavor でアプリを起動する。
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [ValidateSet('local', 'develop', 'staging', 'production')]
    [string]$Flavor,
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$FlutterArgs
)

$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
& fvm flutter run --flavor $Flavor --dart-define-from-file="config/$Flavor.json" @FlutterArgs
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
