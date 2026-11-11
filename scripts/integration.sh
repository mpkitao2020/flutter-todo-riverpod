#!/usr/bin/env bash
# local flavor の統合テスト。端末と Auth / Firestore エミュレータが要る。
set -euo pipefail
cd "$(dirname "$0")/.."
echo "先に別ターミナルで ./scripts/emulators.sh を起動してください。"
exec fvm flutter test integration_test \
  --flavor local \
  --dart-define-from-file=config/local.json \
  "$@"
