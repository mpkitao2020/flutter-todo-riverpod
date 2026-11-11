#!/usr/bin/env bash
# 静的解析、フォーマット、ユニットテストとウィジェットテストをまとめて実行する。
set -euo pipefail
cd "$(dirname "$0")/.."
fvm dart format --output=none --set-exit-if-changed .
fvm flutter analyze
fvm flutter test --dart-define-from-file=config/local.json
