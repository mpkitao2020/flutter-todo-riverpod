---
name: add-tests
description: >
  このリポジトリの unit、widget、integration_test、Firestore ルールのテストを書くときに使う。
  Use when adding or fixing tests, fakes, widget tests, or emulator integration tests.
---

# テストを足す

コマンドは必ず dart-define 付き。

```bash
fvm flutter test --dart-define-from-file=config/local.json
```

- 日付の比較、フィルタ、ソートは純粋関数にして unit テストする。
- repository はインターフェースに対する fake を `test/` に置き、プロバイダを override する。Firebase を unit テストから初期化しない。
- widget テストは `ProviderScope` で `appEnvProvider` と認証、TODO の依存を差し替える。文言ではなく `Key` で探す。
- 空、読込中、失敗をそれぞれ 1 件は見る。
- 端末が要る導線は `integration_test/`。Auth と Firestore は Emulator Suite（Auth `9099`、Firestore `8080`）。Android エミュレータからホストを叩くホスト名は `10.0.2.2`。
- ルールのテストはエミュレータに対する Node の `@firebase/rules-unit-testing`。所有者以外の読み書きが拒否されることを固定する。
- `./scripts/check.sh` を最後に実行する。
