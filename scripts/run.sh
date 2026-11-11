#!/usr/bin/env bash
# 指定した flavor でアプリを起動する。
set -euo pipefail
cd "$(dirname "$0")/.."
flavor="${1:?flavor を指定してください: local|develop|staging|production}"
shift
case "$flavor" in
  local|develop|staging|production) ;;
  *) echo "未知の flavor です: $flavor" >&2; exit 1 ;;
esac
exec fvm flutter run --flavor "$flavor" --dart-define-from-file="config/${flavor}.json" "$@"
