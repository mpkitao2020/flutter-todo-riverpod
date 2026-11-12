# 06 データ

## この章の基礎

画面が Firestore の SDK を直接呼ぶと、テストのたびにエミュレータが要ります。間にリポジトリを置くと、画面は「一覧を見る」「追加する」だけを知り、保存先は差し替えられます。

モデルは作ったあとに中身を書き換えません。変更は新しい値を保存し、Stream が次の一覧を流します。画面の `build` が古いオブジェクトを握ったまま、別の場所でフィールドが変わる、という事故を避けます。

## 読むファイル

- `lib/features/todos/domain/todo.dart`
- `lib/features/todos/domain/todo_repository.dart`
- `lib/features/todos/data/firestore_todo_repository.dart`
- `lib/features/todos/data/todo_mapper.dart`
- `firestore.rules`
- `tool/firestore-rules/test/rules.test.js`

## なぜそう書くか

`Todo` は freezed の不変クラスです。フィールドは `id`、`title`、`completed`、任意の `dueDate`、`createdAt`、`updatedAt` です。Firestore の `Timestamp` への変換はマッパーに閉じ、ドメインの日付は `DateTime` のままです。

パスは `users/{uid}/todos/{todoId}` です。ルールは、サインイン済みで、パスの uid と `request.auth.uid` が同じときだけ読み書きを許します。他人の一覧はルールで落ちます。アプリの if 文では守りません。

`restoreTodo` は削除した TODO を同じ ID で `set` します。新しい ID で作り直すと、「元に戻す」が別の項目になります。

Widget は `todoRepositoryProvider` だけを見ます。本番は `FirestoreTodoRepository`、テストは `FakeTodoRepository` です。

## 手元で確認する操作

ルールのテストは Node と Firebase エミュレータを使います。

```powershell
cd tool/firestore-rules
npm test
```

本人は書けて、別の uid は書けない、という 3 件です。エミュレータが起動できないときは、ログのポート 8080 を見ます。

## 課題

画面の削除ボタンが、Firestore の `delete` を直接呼ばない理由を、テストの差し替えという語を使って書いてください。
