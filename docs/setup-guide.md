# セットアップと開発手順

Windows の PC で、この TODO アプリを動かし、テストし、`develop` へ取り込む手順です。iOS の実機ビルド用 Mac は不要です。

## 1. Flutter を fvm で入れる

このリポジトリの Flutter は `.fvmrc` に固定しています。いまの stable は **3.47.9**（2026-10-29）です。版を上げるときは `.fvmrc` だけを変えれば、手元の `fvm install` と GitHub Actions の両方がその版を使います。

1. [Flutter の Windows 手順](https://docs.flutter.dev/get-started/install/windows) に従い、Git を入れます。
2. Dart か Flutter が一度でも使える状態で、fvm を入れます。

```powershell
dart pub global activate fvm
```

`%LOCALAPPDATA%\Pub\Cache\bin` を PATH に足します。

3. リポジトリのルートで SDK を取ります。

```powershell
fvm install
fvm flutter pub get
fvm flutter doctor
```

以降の Flutter コマンドは `fvm flutter` です。素の `flutter` は使いません。

## 2. Android Studio とエミュレータ

1. Android Studio を入れ、SDK Manager で Android SDK と SDK Command-line Tools を入れます。
2. Device Manager で仮想端末を 1 つ作ります。API 34 以降で十分です。
3. このフォルダを Android Studio で開きます。初回は `fvm flutter pub get` が終わってから開きます。
4. 実行構成の flavor に `local` などを指定し、Additional run args に `--dart-define-from-file=config/local.json` を足します。スクリプトから起動する方が確実です。

```powershell
.\scripts\run.ps1 local
```

デバッグ用キーストアの SHA は、あとで Firebase に登録します。

```powershell
keytool -list -v -alias androiddebugkey -keystore "$env:USERPROFILE\.android\debug.keystore" -storepass android -keypass android
```

`SHA1` と `SHA256` を控えます。リリース用キーストアを作ったあとは、同じコマンドをそのキーストアに対しても実行します。

## 3. 4 つの環境

エントリポイントは `lib/main.dart` だけです。環境ごとの main はありません。

分け方は公式の Flutter flavor と `--dart-define-from-file` です。`flutter_flavorizr` は使っていません。flavorizr は Xcode プロジェクトをツールが書き換えるため、差分が追いにくいです。公式の product flavor と共有スキームなら、アプリ ID と表示名はネイティブ側、Dart の値は JSON と `AppEnv` に残り、両方をテストで突き合わせられます。

| コマンド | flavor | アプリ ID | 表示名 | 接続先 |
| --- | --- | --- | --- | --- |
| `.\scripts\run.ps1 local` | local | `com.mpkitao.fluttertodo.local` | TODO Local | Emulator Suite |
| `.\scripts\run.ps1 develop` | develop | `com.mpkitao.fluttertodo.dev` | TODO Dev | `fluttertodo-mpk-dev` |
| `.\scripts\run.ps1 staging` | staging | `com.mpkitao.fluttertodo.stg` | TODO Stg | `fluttertodo-mpk-dev` |
| `.\scripts\run.ps1 production` | production | `com.mpkitao.fluttertodo` | TODO | `fluttertodo-mpk-prod` |

4 つは別アプリとして並んで入ります。`--flavor` と `--dart-define-from-file=config/<flavor>.json` は必ずセットです。スクリプトが両方を渡します。

正の定数は `lib/core/env/app_env.dart` です。JSON、Android の `applicationId` と `strings.xml`、iOS のバンドル ID と表示名は、テストが一致を見ています。

ビルドだけするとき:

```powershell
fvm flutter build apk --debug --flavor develop --dart-define-from-file=config/develop.json
```

`android/key.properties.example` を `android/key.properties` にコピーし、リリース用キーストアの場所を書くと、release ビルドがその鍵を使います。ファイルが無い間はデバッグ鍵のままなので、手元の `flutter run --release` は通ります。鍵と `key.properties` はコミットしません。

画面の文言は `lib/l10n/app_ja.arb` と `lib/l10n/app_en.arb` です。端末の言語が英語のときは英語、それ以外は日本語です。文言を足すときは両方の arb に同じキーを書き、`fvm flutter gen-l10n` を実行します。

## 4. Firebase CLI とエミュレータ

Node.js を入れたうえで:

```powershell
npm install -g firebase-tools
firebase login
```

エイリアスは `.firebaserc` にあります。`dev` が `fluttertodo-mpk-dev`、`prod` が `fluttertodo-mpk-prod` です。

local を動かすときは、先にエミュレータを起動します。Auth は 9099、Firestore は 8080、UI は 4000 です。ホストの外からも届くよう `0.0.0.0` で待ちます。Android エミュレータからは `10.0.2.2` です。SDK は `localhost` を渡し、ライブラリが Android では `10.0.2.2` に読み替えます。

```powershell
.\scripts\emulators.ps1
```

別の端末で:

```powershell
.\scripts\run.ps1 local
```

メールリンクはエミュレータ UI（`http://127.0.0.1:4000`）に表示されます。アプリの「メールリンク」欄にその URL を貼り、「リンクでサインイン」を押します。

ルールを変えたあとのデプロイ:

```powershell
firebase deploy --only firestore:rules,firestore:indexes --project dev
firebase deploy --only firestore:rules,firestore:indexes --project prod
```

いまのルールは両プロジェクトへ配布済みです。内容は「サインイン済みかつ `users/{uid}` の uid と一致する本人だけが TODO を読み書きできる」です。

## 5. メールリンクをコンソールで有効にする

メールリンク（パスワードなし）は、どちらのプロジェクトでもまだ有効になっていません。コード側は Hosting の `https://<PROJECT_ID>.firebaseapp.com/__/auth/links` を使います。Firebase Dynamic Links は終了しているため使いません。`dynamicLinkDomain` も書きません。

両プロジェクト（`fluttertodo-mpk-dev` と `fluttertodo-mpk-prod`）で、次を行います。

1. Authentication > Sign-in method で、メールリンク（パスワードレス サインイン）を有効にします。メール／パスワードのプロバイダ内の設定です。
2. プロジェクトの設定 > 全般で、Android アプリごとに SHA-1 と SHA-256 を登録します。対象は次の 4 アプリです。
   - `com.mpkitao.fluttertodo.local`
   - `com.mpkitao.fluttertodo.dev`
   - `com.mpkitao.fluttertodo.stg`
   - `com.mpkitao.fluttertodo`
   それぞれに、デバッグキーストアと、あとで作るリリースキーストアの指紋を足します。指紋がないと Android の App Links（`autoVerify`）が検証されません。
3. 独自ドメインをメールリンクに使う場合だけ、Authentication > Settings > Authorized domains にそのドメインを足します。既定の `<PROJECT_ID>.firebaseapp.com` は最初から許可されています。`linkDomain` に既定の `firebaseapp.com` は指定できないため、独自ドメインを使うときだけコンソールと `ActionCodeSettings.linkDomain` を変えます。

iOS の Associated Domains は、develop 系が `applinks:fluttertodo-mpk-dev.firebaseapp.com`、production が `applinks:fluttertodo-mpk-prod.firebaseapp.com` です。実機でユニバーサルリンクを開くには Apple Developer の Associated Domains が要ります。エミュレータの貼り付けはそれなしで動きます。

## 6. いまの画面

コードの読み方は [学習資料](learning/README.md) です。起動できる状態のアプリは、次をまとめて持っています。

- メールリンクのサインイン。画面用の `/todos/123` は無い
- TODO の追加、編集、削除、同じ ID での元に戻す、完了
- タイトル検索、絞り込み、並び替え、下へ引っ張って更新
- 期限、期限切れ、期限日の 9:00（日本時間）の端末内通知
- オフラインの帯
- 端末の言語が英語なら英語、それ以外は日本語
- local 以外の Crashlytics。起動時のスプラッシュ。`key.properties` があるときだけのリリース署名

## 7. テスト

```powershell
# フォーマット、解析、ユニットとウィジェット
.\scripts\check.ps1

# Firestore ルール。Java と firebase-tools が要る
cd tool\firestore-rules
npm ci
npm test
```

統合テストは Android の端末かエミュレータと、起動済みの Auth / Firestore エミュレータが要ります。

```powershell
.\scripts\emulators.ps1
# 別ターミナル
.\scripts\integration.ps1
```

`integration_test/todo_flow_test.dart` が、メールリンクの取得、サインイン、TODO の追加と完了を一通り行います。

## 8. ブランチ

`main` は初期コミットのままです。開発の先頭は `develop` です。GitHub の初期ブランチは `main` のままなので、画面に出す README を `develop` の内容にするなら、リポジトリ設定で既定ブランチを `develop` に変えてください。この手順では `main` へはマージしていません。

1. `develop` を最新にする。
2. `feature/<名前>` を切る。
3. 変更をコミットし、`develop` 向けの PR を開く。説明は日本語。
4. CI が通ったら `develop` へマージする。
5. `develop` や `main` へ機能コミットを直接 push しない。

## 9. GitHub Actions の iOS ビルド

`.github/workflows/ci.yml` は、PR と `develop` / `main` への push で次を実行します。

- `.fvmrc` と同じ Flutter を入れ、`fvm flutter` で format、analyze、ユニットとウィジェットテスト
- Firestore ルールのエミュレータテスト
- 4 flavor の `flutter build apk --debug`（リリース署名なし）
- macOS ランナーで develop と production の `flutter build ios --simulator`

iOS ジョブは「ソースが Mac 上でコンパイルできるか」の確認です。署名も、実機インストールも、App Store への提出もしません。

Flutter 3.47 では `flutter build ios --no-codesign` でも実機向けビルドになり、`DEVELOPMENT_TEAM` がないと失敗します。契約前の CI では `--simulator` を使い、シミュレータ向けにコンパイルします。チーム ID をプロジェクトに入れたあとは、同じジョブを `--no-codesign` や署名付きの `flutter build ipa` に切り替えられます。

あとから TestFlight へ出すには次が要ります。

- Apple Developer Program の契約
- 配布用証明書と Provisioning Profile
- App Store Connect のアプリ登録（バンドル ID は flavor ごと）
- 署名付き `flutter build ipa`。Codemagic か、証明書を GitHub Actions の secret に置いた macOS ジョブで TestFlight へアップロードする

Windows だけではこの配布は完結しません。

統合テスト（`.github/workflows/integration.yml`）は毎 PR では動きません。Android エミュレータの起動は 15 分以上かかり、システムイメージの取得で失敗しやすいためです。Actions の「統合テスト」から手動実行でき、毎週月曜 18:00 UTC にも動きます。

## 10. Codex で開発する

手順の調査メモは [codex-best-practices.md](codex-best-practices.md) です。

1. リポジトリを Codex で信頼する。信頼するまで `.codex/config.toml` は読まれません。
2. 常時のルールは `AGENTS.md` です。
3. 繰り返し作業は `.agents/skills/` です。機能追加、テスト、確認コマンド、環境の変更があります。
4. 依頼例: 「期限の表示を直して。`add-feature` と `add-tests` に従い、`develop` から `feature/` を切る。」
5. 完了前に `.\scripts\check.ps1` を実行させます。

モデル名や「承認なしで何でも実行」はリポジトリに書いていません。個人の `~/.codex/config.toml` を上書きしないためです。
