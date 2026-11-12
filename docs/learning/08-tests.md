# 08 テスト

## この章の基礎

テストは、失敗したときに見る範囲で分けます。

- 単体テストは、関数と変換だけを見ます。Widget も Firebase も要りません。
- Widget テストは、画面のキーと文言を見ます。プラグインは偽物にします。
- ルールテストは、Firestore のセキュリティルールだけを見ます。
- 統合テストは、エミュレータと端末の上で、サインインから完了までを通します。
- CI は、手元と同じコマンドを pull request で走らせます。

全部を 1 つの遅いテストにまとめると、文言のミスとルールのミスの区別がつきません。

## 読むファイル

- `test/features/todos/todo_list_page_test.dart`
- `test/localized_app.dart`
- `test/features/auth/sign_in_page_test.dart`
- `tool/firestore-rules/package.json`
- `integration_test/todo_flow_test.dart`
- `.github/workflows/ci.yml`
- `.github/workflows/integration.yml`
- `scripts/check.ps1`

## なぜそう書くか

`TodoListPage` を出すテストは、`onlineProvider` を `Stream.value(true)` にし、期限通知を何もしない実装にします。オフラインのテストだけ `false` です。サインイン画面のテストは `emailLinkHandlerProvider` を静かな実装にします。これを省くと、テストが `app_links` を作ろうとして落ちます。

文言のテストは `localizedApp` でロケールを `ja` に固定します。英語の確認は検索ラベルの 1 件だけです。端末の言語に任せると、CI の言語で落ちます。

iOS の CI は `flutter build ios --simulator` です。`flutter build ios --no-codesign` でも、実機向けビルドは Development Team が無いと失敗します。シミュレータ向けならチーム無しで通ります。配布用の IPA は作りません。

統合テストは通常の pull request では走らせません。Android エミュレータが遅く、落ち方もネットワークに寄るためです。手動の `workflow_dispatch` と、月曜の定期実行です。

手元の一式は `.\scripts\check.ps1` です。整形、解析、単体と Widget のテストをまとめて見ます。

## 手元で確認する操作

```powershell
.\scripts\check.ps1
```

解析に info が残ると、このリポジトリでは失敗扱いになります。`use_build_context_synchronously` は、`await` のあとで `context.mounted` を見てから画面を触ると消えます。

## 課題

Widget テストが `dueNotificationSchedulerProvider` を override する理由を、1 文で書いてください。単体テストの `due_notification_time_test.dart` が、同じ override を要らない理由も書いてください。
