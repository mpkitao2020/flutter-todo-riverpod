# local flavor の統合テスト。端末と Auth / Firestore エミュレータが要る。
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
Write-Host '先に別ターミナルで .\scripts\emulators.ps1 を起動してください。'
& fvm flutter test integration_test --flavor local --dart-define-from-file=config/local.json @args
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
