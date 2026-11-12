# 07 表示ルール

## この章の基礎

絞り込み、並び替え、期限切れの判定は、Widget の `build` に書き始めるとテストが画面の起動を要求します。同じ入力なら同じ出力になる関数に出すと、日付を固定した単体テストで足ります。

通知の時刻も同じです。「いつ鳴らすか」は純粋関数、「端末に予約する」はプラグイン、と分けます。

## 読むファイル

- `lib/features/todos/domain/todo_due.dart`
- `lib/features/todos/domain/todo_query.dart`
- `lib/features/todos/domain/due_notification_time.dart`
- `lib/features/todos/data/due_notification_scheduler.dart`
- `lib/core/time/clock.dart`

## なぜそう書くか

`isOverdue` は、未完了で期限があり、期限の日付が今日より前のときだけ真です。今日が期限の項目は期限切れにしません。「今日中」はまだ間に合う、というルールです。

`arrangeTodos` は、タイトルの部分一致、絞り込み、並び替えの順です。検索が空なら絞り込みだけです。期限順では、期限の無い項目を末尾にします。元のリストは並べ替えません。Stream が流した一覧を、画面が勝手に破壊しないためです。

時計は `Clock` です。テストは固定の「今」を渡します。`DateTime.now()` をドメインに直書きすると、昨日のテストが明日落ちます。

通知は、未完了で期限があり、その日の 9:00（`Asia/Tokyo`）がまだ先のときだけ予約します。9 時を過ぎた期限、完了、期限なしは鳴らしません。予約は `AndroidScheduleMode.inexactAllowWhileIdle` です。正確なアラーム権限は取りません。

Android は `POST_NOTIFICATIONS` と、再起動後に予約を戻す受信側をマニフェストに持ちます。権限の要求は、スケジューラが最初に動くときです。

表示の「作成日が新しい順」は画面の言語に従います。単体テストが読む `todoSortLabel` は日本語のままです。Widget テストはロケールを日本語に固定して、画面の文を見ます。

## 手元で確認する操作

```powershell
fvm flutter test --dart-define-from-file=config/local.json test/features/todos/todo_due_test.dart test/features/todos/todo_query_test.dart test/features/todos/due_notification_time_test.dart
```

アプリでは、期限を昨日にした未完了が「期限切れ」になり、並び替えを期限にすると「期限がない項目は末尾です。」と出ます。

## 課題

検索、絞り込み、並び替えのうち、Firestore のクエリにせず端末側の関数でやっているものを全部挙げてください。理由は「一覧の件数が学習用の規模だから」で足ります。
