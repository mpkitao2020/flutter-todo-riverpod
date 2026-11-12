# 03 状態

## この章の基礎

`Stream` は、時間が進むと値やエラーを届ける列です。Firebase の「今のユーザー」や「TODO の一覧」は、1 回の `Future` では足りません。画面は届いた最新値を表示します。

Flutter の `FutureBuilder` や `StreamBuilder` でも同じことはできます。このアプリは Riverpod に寄せ、Widget がデータの取得先を直接知らないようにします。テストは `ProviderScope` の `overrides` で実装を差し替えます。

`AsyncValue` は、読み込み中、値、エラーの 3 つです。`when` で 3 つとも描きます。どれか 1 つを省くと、失敗が無言の読み込み中になります。

## 読むファイル

- `lib/features/auth/application/auth_providers.dart`
- `lib/features/todos/application/todo_providers.dart`
- `lib/core/network/network_status_provider.dart`
- `lib/features/todos/application/due_notification_provider.dart`
- 各ファイルの隣にある `*.g.dart`

## なぜそう書くか

プロバイダは `riverpod_generator` で書きます。`@Riverpod` の付いた関数を手でプロバイダクラスにはしません。生成は次です。

```powershell
fvm dart run build_runner build
```

生成ファイルはコミットします。CI が生成コマンドに頼らず、同じコードを解析できるようにするためです。

テストが差し替えるプロバイダには `dependencies` を書きます。空でも `dependencies: []` が要ります。書かないと、override の依存解決が意図とずれます。

`authUser` は `retry: noProviderRetry` です。Riverpod 3 は Stream の失敗を既定で再試行し、画面が `AsyncError` に着かないことがあります。認証の失敗は「確認しています」のままにせず、再試行ボタンを出します。

`todos` は `authUser` と `todoRepository` に依存します。ユーザーがいないときは空の Stream を返します。サインイン前に Firestore を購読しないためです。

絞り込みと並び替えは `TodoListFilter` と `TodoListSort` です。一覧そのものとは別の状態です。検索文字列はページの State に残し、表示の直前に `arrangeTodos` へ渡します。

`online` と期限通知のスケジューラは、Widget テストでは必ず override します。実機のプラグインをテストから呼ぶと落ちるためです。

## 手元で確認する操作

`test/features/todos/todo_list_page_test.dart` の `_pump` を読み、override しているプロバイダを数えてください。認証、TODO、通信、通知が偽物になっています。

```powershell
fvm flutter test --dart-define-from-file=config/local.json test/features/todos/todo_list_page_test.dart
```

## 課題

`authUser` の失敗を再試行しない理由を、画面に出る文言と結びつけて 2 文で書いてください。実装は `noProviderRetry` と `AuthGate` です。
