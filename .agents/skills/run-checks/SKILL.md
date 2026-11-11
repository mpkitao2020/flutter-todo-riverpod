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

iOS を署名なしで確認するときは、チーム ID がない間はシミュレータ向けにする。`flutter build ios --no-codesign` は Flutter 3.47 では実機向けのままで、DEVELOPMENT_TEAM がないと失敗する。

```bash
fvm flutter build ios --simulator --flavor develop --dart-define-from-file=config/develop.json
```

チーム ID を入れたあとの実機向け確認:

```bash
fvm flutter build ios --no-codesign --flavor develop --dart-define-from-file=config/develop.json
```
