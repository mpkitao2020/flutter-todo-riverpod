# Auth と Firestore のエミュレータを起動する。local flavor から接続する。
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
if (-not (Get-Command firebase -ErrorAction SilentlyContinue)) {
    Write-Error 'firebase コマンドがありません。npm install -g firebase-tools を実行してください。'
}
& firebase emulators:start --project fluttertodo-mpk-dev
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
