# 04 Firebase

## この章の基礎

アプリが使う外部サービスは、起動の失敗と、開発中の接続先を分けて考えます。初期化に失敗したまま先へ進むと、あとから出る例外の原因が分かりません。開発中のデータを本番のプロジェクトへ書かないために、local だけエミュレータへ向けます。

## 読むファイル

- `lib/bootstrap.dart`
- `lib/core/firebase/firebase_initializer.dart`
- `lib/core/firebase/firebase_emulator.dart`
- `lib/core/firebase/firebase_options.dart`
- `lib/core/firebase/crash_reporting.dart`
- `firebase.json`
- `android/app/src/<flavor>/google-services.json`
- `ios/config/<flavor>/GoogleService-Info.plist`

## なぜそう書くか

`bootstrap` は Firebase を初期化し、そのあと Crashlytics を入れます。順番を逆にすると、初期化前のクラッシュを送ろうとして失敗します。

`crashReportsEnabled` は `useEmulator` が偽のときだけ真です。local の例外を本番の Crashlytics へ送りません。それ以外の flavor では、Flutter のフレームワークエラーと、ゾーンの外のエラーを致命的なクラッシュとして記録します。

local の Auth はポート 9099、Firestore は 8080 です。Android エミュレータからホストマシンを叩く HTTP は `10.0.2.2` ですが、Firebase SDK は `localhost` を自分で読み替えます。アプリのコードがホストを勝手に書き換えません。

`firebase.json` のエミュレータホストは `0.0.0.0` です。`127.0.0.1` だけにバインドすると、Android エミュレータから届きません。

Crashlytics の Gradle プラグインは `3.0.6` です。Android Gradle Plugin 9 系に合わせた版です。

## 手元で確認する操作

エミュレータを起動します。Windows では `.\scripts\emulators.ps1`、シェルでは `./scripts/emulators.sh` です。

別の端末で `.\scripts\run.ps1 local` を実行します。サインイン用のリンクは、エミュレータのログに出ます。クラウドのメールは飛びません。

初期化をわざと壊す実験は、JSON のプロジェクト ID を空にして起動し、`StartupErrorApp` の文言が出るところまで見て、すぐに戻します。

## 課題

local で Crashlytics の送信が止まる条件を、`crash_reporting.dart` の関数名で答えてください。
