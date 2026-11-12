# 09 演習

新しい画面は足しません。一覧の上に「未完了 n 件」を、これまでの形のまま足します。`go_router` も新しい `main` も要りません。

## 完成の形

サインイン後の一覧で、検索欄の上に `未完了 2 件` のように出ます。0 件のときも出します。完了済みは数えません。英語の端末では arb に足した英文が出ます。

## チェックリスト

章 07 と同じく、数え方は Widget の外です。

1. `lib/features/todos/domain/` に、`List<Todo>` を受けて未完了の件数を返す関数を足す。
2. `test/features/todos/` に、空、全部完了、混在の 3 件の単体テストを書く。
3. `lib/l10n/app_ja.arb` と `app_en.arb` に、件数を受け取る文言を同じキーで足す。
4. `fvm flutter gen-l10n` を実行し、生成ファイルをコミットする。
5. `TodoListPage` は、いま表示している絞り込み後の一覧ではなく、絞る前の全件から数える。検索で隠れても、未完了の総数は変わらない、というルールにします。
6. Widget テストを 1 つ足す。ロケールは `ja` のまま、`未完了 1 件` のような文を `find.text` で見る。
7. `fvm flutter analyze` と `fvm flutter test --dart-define-from-file=config/local.json` を通す。

## やってはいけないこと

- 画面から `FirebaseFirestore.instance` を呼ばない。件数は渡された `List<Todo>` から計算します。
- ドメイン関数の中で `DateTime.now()` や `AppLocalizations` を呼ばない。件数と文言は別です。
- `develop` へ直接コミットしない。作業ブランチを切り、pull request を `develop` に出します。`main` にはマージしません。

## 詰まったとき

件数の関数が Widget テストだけでしか落ちないときは、章 08 の override が欠けています。文言が英語になるときは、`localizedApp` のロケールです。生成ファイルが古いときは、arb を直したあとに `gen-l10n` を忘れています。
