# AGENTS.md

学習用の Flutter TODO アプリ。対象は Android と iOS。開発 PC は Windows。iOS の実機配布はしない。

## コマンド

Flutter は必ず fvm 経由で、`.fvmrc` の版を使う。素の `flutter` は使わない。

```bash
fvm install
fvm flutter pub get
./scripts/run.sh local          # develop | staging | production
./scripts/check.sh              # format、analyze、test
fvm dart run build_runner build # 生成コード。生成物はコミットする
```

Windows では `.\scripts\run.ps1 local` と `.\scripts\check.ps1`。

```bash
fvm flutter test --dart-define-from-file=config/local.json
cd tool/firestore-rules && npm ci && npm test
./scripts/emulators.sh    # 別ターミナルで ./scripts/integration.sh
```

テストはコンパイル時定数が要る。統合テストは local flavor と、起動済みのエミュレータと、端末が要る。

## 構成

- エントリポイントは `lib/main.dart` だけ。環境ごとの main は作らない。
- `lib/core`: 環境、テーマ、Firebase 初期化。
- `lib/features/<機能>/{domain,data,application,presentation}`。
- モデルは freezed で不変。画面は repository 経由だけでデータを読む。
- 状態は riverpod_generator。テストで override する provider は `dependencies` を宣言する。
- 環境の正は `AppEnv`。`config/<flavor>.json` とネイティブの flavor はそれと一致させる。

| flavor | アプリ ID | Firebase |
| --- | --- | --- |
| local | `com.mpkitao.fluttertodo.local` | `fluttertodo-mpk-dev` の Emulator Suite |
| develop | `com.mpkitao.fluttertodo.dev` | `fluttertodo-mpk-dev` |
| staging | `com.mpkitao.fluttertodo.stg` | `fluttertodo-mpk-dev` |
| production | `com.mpkitao.fluttertodo` | `fluttertodo-mpk-prod` |

## テストとブランチ

- ロジックは unit、画面は widget、エミュレータ越しの導線は `integration_test`。
- ブランチは `develop` から `feature/<名前>`。PR の向き先は `develop`。説明は日本語。
- `main` と `develop` へ機能を直接 push しない。`main` は初期コミットのまま。

## やること

- コメント、README、`docs/` は日本語。
- 空、読込中、失敗の状態を画面に出す。
- 生成ファイル（`*.g.dart`、`*.freezed.dart`）をコミットする。

## やらないこと

- `dynamicLinkDomain`、匿名認証、独自の確認コードは使わない。メールリンクは Hosting の `__/auth/links`。
- local 以外でエミュレータに繋がない。production に試験データを書かない。
- キーストア、`key.properties`、サービスアカウント鍵をコミットしない。
- 5 つ目の flavor を、Firebase アプリ登録なしで足さない。
