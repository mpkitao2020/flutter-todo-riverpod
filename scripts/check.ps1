# 静的解析、フォーマット、ユニットテストとウィジェットテストをまとめて実行する。
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')

& fvm dart format --output=none --set-exit-if-changed .
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
& fvm flutter analyze
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
& fvm flutter test --dart-define-from-file=config/local.json
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
