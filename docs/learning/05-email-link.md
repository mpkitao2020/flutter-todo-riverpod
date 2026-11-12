# 05 認証とリンク

## この章の基礎

モバイルのディープリンクは、「この URL を OS がこのアプリに渡す」という契約です。契約は Android の intent-filter と iOS の Associated Domains に書きます。Dart のルータとは別です。

このアプリが受け取る URL は、環境ごとの次の形だけです。

`https://<PROJECT_ID>.firebaseapp.com/__/auth/links`

develop 系は `fluttertodo-mpk-dev`、production は `fluttertodo-mpk-prod` です。TODO の ID を含む画面用のパスはありません。

## 読むファイル

- `lib/features/auth/data/action_code_settings_builder.dart`
- `lib/features/auth/application/auth_providers.dart` の `EmailLinkHandler`
- `lib/features/auth/data/firebase_auth_repository.dart`
- `lib/features/auth/data/pending_email_store.dart`
- `android/app/src/main/AndroidManifest.xml` の intent-filter
- `ios/Runner/Runner-dev.entitlements` と `Runner-prod.entitlements`

## なぜそう書くか

メールリンクはパスワードを保存しません。`ActionCodeSettings` の URL は Hosting の `/__/auth/links` で、`handleCodeInApp` は真です。`dynamicLinkDomain` と `linkDomain` は使いません。Dynamic Links は使わない、という前提です。

`EmailLinkHandler` は `app_links` から起動時と着信の URL を受けます。Firebase がメールリンクだと認めるときだけ `completeSignIn` します。それ以外の URL は無視します。

送信したメールアドレスは `SharedPreferences` に残します。リンクを開いた端末が、どのアドレスで完了するかを知るためです。別の端末で開くと、アドレスが無くて失敗します。失敗の種別は `AuthFailureKind` で、画面の言語に翻訳します。

local には OS のリンク受け渡しが無いので、画面の貼り付け欄を使います。develop 以降の画面には、受信箱をこの端末で開く案内が出ます。

Android の `launchMode` は `singleTask` です。リンクで新しいタスクを増やさず、今のアプリへ URL を渡します。

## 手元で確認する操作

`test/features/auth/auth_logic_test.dart` を読み、ActionCodeSettings の URL と、`linkDomain` が空であることの確認を見つけます。

```powershell
fvm flutter test --dart-define-from-file=config/local.json test/features/auth/auth_logic_test.dart
```

実機で試すときは、Firebase コンソールでメールリンクを有効にし、Android はデバッグ証明書の SHA-1 と SHA-256 をアプリに登録します。この登録はコードでは代わりにできません。

## 課題

`/todos/123` が無いことを、不具合ではなく一覧アプリの形として説明してください。メールリンクの URL が、なぜ画面のパスと別かも含めます。
