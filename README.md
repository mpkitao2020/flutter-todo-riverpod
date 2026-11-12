# Flutter TODO（Riverpod）

学習用の TODO アプリです。状態管理は Riverpod、データは Firestore、サインインは Firebase のメールリンクです。Flutter は [fvm](https://fvm.app) で **3.47.9**（stable）に固定しています。

開発の先頭は `develop` です。`main` は初期コミットのままです。

## ドキュメント

- [セットアップと開発手順](docs/setup-guide.md)
- [学習資料](docs/learning/README.md)
- [Codex の使い方](docs/codex-best-practices.md)
- エージェント向けの規約は `AGENTS.md`

## 4 つの環境

| flavor | アプリ ID | 表示名 | Firebase |
| --- | --- | --- | --- |
| local | `com.mpkitao.fluttertodo.local` | TODO Local | `fluttertodo-mpk-dev` の Emulator Suite |
| develop | `com.mpkitao.fluttertodo.dev` | TODO Dev | `fluttertodo-mpk-dev` |
| staging | `com.mpkitao.fluttertodo.stg` | TODO Stg | `fluttertodo-mpk-dev`（develop と共有） |
| production | `com.mpkitao.fluttertodo` | TODO | `fluttertodo-mpk-prod` |

エントリポイントは `lib/main.dart` だけです。アプリ ID と表示名は Flutter の flavor、Dart の値は `config/<flavor>.json` の `--dart-define-from-file` です。`flutter_flavorizr` は使っていません。理由は手順書に書いてあります。

## 起動と確認

```powershell
fvm install
fvm flutter pub get
.\scripts\emulators.ps1
.\scripts\run.ps1 local
.\scripts\check.ps1
```

develop / staging / production は `.\scripts\run.ps1 <flavor>` です。メールリンクはコンソールでの有効化と、Android の SHA 登録が終わるまで実プロジェクトでは完了しません。手順は [セットアップ](docs/setup-guide.md) にあります。

## できること

- メールリンクでサインインし、サインアウトする
- TODO の追加、編集、削除、完了
- 期限と、今日より前の未完了の期限切れ表示
- すべて / 未完了 / 完了の絞り込み
- 作成日、期限、タイトルでの並び替え
- 画面の文言は端末の言語に従い、日本語と英語

データは `users/{uid}/todos/{todoId}` です。読み書きできるのはその uid の本人だけです。
