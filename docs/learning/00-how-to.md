# 00 読み方

## この章の基礎

Flutter のアプリは、1 つのプロセスの中で Widget の木を何度も作り直して画面にします。このリポジトリでは、その入口が `lib/main.dart` だけです。環境ごとの `main` はありません。

## 読むファイル

- `docs/setup-guide.md`
- `lib/main.dart`
- `scripts/run.ps1` または `scripts/run.sh`
- `README.md`

## なぜそう書くか

`main` は `AppEnv.current` を読み、`bootstrap` で Firebase を用意してから `TodoApp` を出します。初期化に失敗したときは `StartupErrorApp` に落ちます。成功した画面と失敗した画面を同じ `try` の外に分けると、失敗の理由がスプラッシュのまま消えません。

`ProviderScope` の `overrides` で、起動時に決めた `AppEnv` を渡します。テストも同じ口から別の環境や偽物を差し込みます。

## 手元で確認する操作

Windows では、リポジトリのルートで次を実行します。

```powershell
.\scripts\run.ps1 local
```

local は Auth と Firestore のエミュレータが要ります。手順は `docs/setup-guide.md` の 4 章です。エミュレータなしでクラウドへつなぐときは `develop` です。

```powershell
.\scripts\run.ps1 develop
```

表示名が `TODO Local` または `TODO Dev` なら、選んだ flavor がアプリまで届いています。

## 課題

`lib/main.dart` の `catch` が、どの Widget を `runApp` しているか、紙に 1 行で書いてください。次の章で、その Widget の中身を読みます。
