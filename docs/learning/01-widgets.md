# 01 画面

## この章の基礎

`build` は「今の状態から Widget の木を返す関数」です。フィールドを後から書き換えて画面を更新するのではありません。入力が変わったら、Flutter が `build` を再実行します。

木の中でテストや読み上げが特定の Widget を指すときは `Key` を付けます。見た目の文言は `Text` に直書きせず、後から言語を切り替えられるようにします。

一覧を指で引っ張って更新するには、子がスクロールできる必要があります。中身が空でも `ListView` と `AlwaysScrollableScrollPhysics` を組み合わせると、`RefreshIndicator` が反応します。

## 読むファイル

- `lib/app.dart`
- `lib/features/auth/presentation/auth_gate.dart`
- `lib/features/auth/presentation/sign_in_page.dart`
- `lib/features/todos/presentation/todo_list_page.dart`
- `lib/features/todos/presentation/todo_editor_dialog.dart`
- `lib/l10n/app_ja.arb` と `lib/l10n/app_en.arb`
- `lib/core/network/network_status.dart`

## なぜそう書くか

`TodoApp` は `MaterialApp` を 1 つ持ち、テーマと文言の委譲先を決め、`home` に `AuthGate` を置きます。認証の読み込み中、失敗、未サインイン、サインイン済みで、子を切り替えます。画面遷移用のパスは作りません。追加と編集は `showDialog` です。

`TodoListPage` は `ConsumerStatefulWidget` です。検索欄の `TextEditingController` は State が持ち、`dispose` で捨てます。コントローラは Widget の引数ではなく、Widget が作り直されても残したい資源だからです。

削除の直後は `SnackBar` の「元に戻す」で、同じ ID の `restoreTodo` を呼びます。確認ダイアログで消したあとに取り消せる、という操作の順番です。

オフラインの帯は `onlineProvider` が `false` のときだけ出します。値がまだ無い間はオンライン扱いにします。未確定のときに赤い帯を出さないためです。

文言は `AppLocalizations.of(context)` です。端末の言語が英語なら英語、それ以外は日本語です。`gen-l10n` の生成物は `lib/l10n/app_localizations*.dart` で、手で直しません。直すのは arb です。

チェックボックスには `semanticLabel` を付け、検索欄は `labelText` にします。読み上げと、タップ領域のガイドラインを満たすためです。

起動直後の青い画面は `flutter_native_splash` がネイティブ側に書いたスプラッシュです。Flutter の最初のフレームとは別物です。

## 手元で確認する操作

local で起動し、次を順に触ります。

1. メールを送り、エミュレータのリンクを貼ってサインインする。
2. TODO を追加し、行の編集ボタンでタイトルを変える。
3. 検索欄にタイトルの一部を入れる。
4. 一覧を下へ引っ張る。
5. 削除し、「元に戻す」を押す。
6. 機内モードにする。赤い帯が出る。
7. 端末の言語を English にして開き直す。検索欄が `Search by title` になる。

## 課題

`todo_list_page.dart` で、空の一覧でも下へ引っ張れる理由になっている Widget の名前を 2 つ挙げてください。答えは `_scrollableFill` の中にあります。
