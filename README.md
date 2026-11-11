# Flutter TODO（Riverpod）

自分用の学習サンプルです。状態管理は Riverpod、データは後続のフィーチャーで Firestore に置きます。Flutter は [fvm](https://fvm.app) で **3.47.9**（stable）に固定しています。

Android と iOS を対象にします。開発 PC は Windows を想定し、iOS の実機配布は行いません。iOS のビルド確認は GitHub Actions の macOS ランナーで行います。

## 4 つの環境

| flavor | アプリ ID | 表示名 | Firebase |
| --- | --- | --- | --- |
| local | `com.mpkitao.fluttertodo.local` | TODO Local | `fluttertodo-mpk-dev` の Emulator Suite |
| develop | `com.mpkitao.fluttertodo.dev` | TODO Dev | `fluttertodo-mpk-dev` |
| staging | `com.mpkitao.fluttertodo.stg` | TODO Stg | `fluttertodo-mpk-dev`（develop と共有） |
| production | `com.mpkitao.fluttertodo` | TODO | `fluttertodo-mpk-prod` |

エントリポイントは `lib/main.dart` だけです。アプリ ID と表示名は Flutter の flavor（Android product flavor と iOS の共有スキーム）で分け、Dart の環境値は `config/<flavor>.json` を `--dart-define-from-file` で渡します。`flutter_flavorizr` は使っていません。公式の仕組みの方が、Xcode プロジェクトをツールに書き換えられず、差分を追えます。

## よく使うコマンド

```powershell
fvm install
fvm flutter pub get
.\scripts\run.ps1 local
fvm flutter test --dart-define-from-file=config/local.json
fvm flutter analyze
fvm dart format --output=none --set-exit-if-changed .
```

macOS / Linux では `./scripts/run.sh local` と `./scripts/check.sh` を使います。

## ブランチ

機能は `develop` から切った `feature/<名前>` で作り、`develop` へ PR します。`main` は初期コミットのままです。

Codex で手を入れるときは `AGENTS.md` と `docs/codex-best-practices.md` を見る。スキルは `.agents/skills/`。

セットアップ手順の全文は、後続の `docs/setup-guide.md` に置きます。
