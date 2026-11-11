#!/bin/sh
# ビルド中の flavor に対応する GoogleService-Info.plist をアプリ束へコピーする。
set -eu

flavor="${FLAVOR_NAME:-}"
if [ -z "$flavor" ]; then
  echo "FLAVOR_NAME が空です。local / develop / staging / production のスキームでビルドしてください。" >&2
  exit 1
fi

source="${SRCROOT}/config/${flavor}/GoogleService-Info.plist"
dest_dir="${BUILT_PRODUCTS_DIR}/${PRODUCT_NAME}.app"
dest="${dest_dir}/GoogleService-Info.plist"

if [ ! -f "$source" ]; then
  echo "GoogleService-Info.plist がありません: $source" >&2
  exit 1
fi

mkdir -p "$dest_dir"
cp "$source" "$dest"
