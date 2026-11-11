#!/usr/bin/env bash
# Auth と Firestore のエミュレータを起動する。local flavor から接続する。
set -euo pipefail
cd "$(dirname "$0")/.."
if ! command -v firebase >/dev/null 2>&1; then
  echo "firebase コマンドがありません。npm install -g firebase-tools を実行してください。" >&2
  exit 1
fi
exec firebase emulators:start --project fluttertodo-mpk-dev
