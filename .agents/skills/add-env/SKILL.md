---
name: add-env
description: >
  flavor や環境ごとのアプリ ID、表示名、Firebase プロジェクト、設定 JSON を変えるときに使う。
  新しい環境を足す前の確認リストも含む。
  Use when changing flavors, app ids, dart-define config, or adding an environment.
---

# 環境を変える

製品としての環境は 4 つだけ: `local`、`develop`、`staging`、`production`。5 つ目を足す前に、Firebase へアプリを登録し、アプリ ID を所有者に確認する。登録前に flavor だけ増やさない。

既存の値を変えるときは、次を同じ PR で揃える。

1. `lib/core/env/app_env.dart` の定数。ここが正。
2. `config/<flavor>.json`。キーは `FLAVOR` `APP_NAME` `APP_ID` `FIREBASE_PROJECT_ID` `USE_EMULATOR` `AUTH_LINK_HOST`。
3. `android/app/build.gradle.kts` の `applicationId`。
4. `android/app/src/<flavor>/res/values/strings.xml` の `app_name`。AGP 9 では `resValue` を使わない。
5. iOS の `Debug-<flavor>` `Profile-<flavor>` `Release-<flavor>` にある `PRODUCT_BUNDLE_IDENTIFIER` と `APP_DISPLAY_NAME`、共有スキーム `<flavor>.xcscheme`。
6. Firebase を使うなら `android/app/src/<flavor>/google-services.json`、`ios/config/<flavor>/GoogleService-Info.plist`、`lib/core/firebase/firebase_options_<flavor>.dart`。
7. メールリンクを使うなら Android の intent-filter のホストと、iOS の Associated Domains `applinks:<PROJECT_ID>.firebaseapp.com`。`dynamicLinkDomain` は書かない。
8. `test/core/env/app_env_test.dart` が JSON、Gradle、表示名、バンドル ID の一致を見ている。テストを更新して `./scripts/check.sh` を通す。

`local` だけ `USE_EMULATOR` を true にする。develop と staging は同じ Firebase プロジェクト `fluttertodo-mpk-dev` を共有し、アプリ ID で並べてインストールする。
