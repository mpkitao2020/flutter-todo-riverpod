---
name: run-checks
description: >
  このリポジトリで format、analyze、テスト、生成、flavor 付きの起動を行うときに使う。
  Use when running checks, tests, the analyzer, code generation, or a flavored Flutter build.
---

# 確認コマンド

リポジトリのルートで実行する。Flutter は fvm だけを使う。

```bash
fvm install
fvm flutter pub get
fvm dart format --output=none --set-exit-if-changed .
fvm flutter analyze
fvm flutter test --dart-define-from-file=config/local.json
fvm dart run build_runner build
```

まとめて見るときは `./scripts/check.sh`。Windows は `.\scripts\check.ps1`。

起動:

```bash
./scripts/run.sh local
./scripts/run.sh develop
./scripts/run.sh staging
./scripts/run.sh production
```

`--flavor` と `--dart-define-from-file=config/<flavor>.json` はセットで渡す。片側だけにしない。

Android のデバッグ APK:

```bash
fvm flutter build apk --debug --flavor develop --dart-define-from-file=config/develop.json
```

iOS は Mac 上、または GitHub Actions の macOS ランナーで、署名なし:

```bash
fvm flutter build ios --no-codesign --flavor develop --dart-define-from-file=config/develop.json
```
