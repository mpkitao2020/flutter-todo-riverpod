# 02 環境

## この章の基礎

Flutter の Dart コードは、Android と iOS のアプリの中で動きます。アプリ ID、表示名、Firebase の設定ファイル、通知の権限は、Dart が実行されるより前にネイティブ側が決めます。Dart の定数とネイティブの設定が食い違うと、別の Firebase プロジェクトへ接続したり、メールリンクを受け取れなかったりします。

## 読むファイル

- `lib/core/env/app_env.dart`
- `config/local.json`、`config/develop.json`、`config/staging.json`、`config/production.json`
- `android/app/build.gradle.kts`
- `android/app/src/<flavor>/google-services.json`
- `android/app/src/<flavor>/res/values/strings.xml` の表示名
- `ios/Runner.xcodeproj/project.pbxproj` の `FLAVOR_NAME`
- `android/key.properties.example`
- `pubspec.yaml` の `flutter_native_splash`

## なぜそう書くか

正の定数は `AppEnv` です。起動時の JSON は `--dart-define-from-file=config/<flavor>.json` で渡り、`AppEnv.current` が中身を検査します。`--flavor` と JSON は必ずセットです。片方だけだと、ネイティブのアプリ ID と Dart の接続先がずれます。

local と develop と staging は Firebase プロジェクト `fluttertodo-mpk-dev` を共有し、アプリ ID だけ違います。production は `fluttertodo-mpk-prod` です。local だけ `useEmulator` が真で、Auth と Firestore をエミュレータへ向けます。

iOS の `FLAVOR_NAME` は、ビルド設定の `buildSettings` の中に置きます。閉じ括弧の外に書くと、コピー用スクリプトが flavor を空だと判断して止まります。

リリース署名は `android/key.properties` があるときだけ使います。無い間はデバッグ鍵のままなので、鍵をコミットせずに release ビルドの形を試せます。鍵と `key.properties` は git に入れません。

スプラッシュの色は `pubspec.yaml` の `#1565C0` と、暗い側の `#0D47A1` です。生成物は Android の起動背景と iOS の LaunchScreen 側にあります。

## 手元で確認する操作

```powershell
fvm flutter test --dart-define-from-file=config/local.json test/core/env/app_env_test.dart
```

環境の定数と、Android / iOS の ID が一致するテストが通ります。表示名を変える実験をするときは、JSON だけでなく `strings.xml` と iOS の `APP_DISPLAY_NAME` も揃えてから、このテストを見ます。

## 課題

local のアプリ ID と、production の Firebase プロジェクト ID を、`AppEnv` から写してください。JSON とネイティブのどちらを先に信じるかも、1 文で書いてください。
