/// gen-l10n が生成した文言。手で編集しない。

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get signInLead => 'パスワードのないメールリンクでサインインします。';

  @override
  String get emailLinkHelp => '送信後、受信箱を開き、届いたメールのリンクをこの端末でタップしてください。';

  @override
  String get emailLabel => 'メールアドレス';

  @override
  String get sending => '送信しています';

  @override
  String get sendLink => 'リンクを送信';

  @override
  String get emulatorLinkHelp => 'local では、エミュレータの画面に出たリンクを貼り付けます。';

  @override
  String get emailLinkLabel => 'メールリンク';

  @override
  String get completeLink => 'リンクでサインイン';

  @override
  String get invalidEmail => 'メールアドレスの形式が正しくありません。';

  @override
  String get linkSentEmulator => 'サインイン用のリンクを送信しました。同じ端末で開いてください。';

  @override
  String get linkSentDevice =>
      'サインイン用のリンクを送信しました。受信箱を開き、届いたメールのリンクをこの端末でタップしてください。';

  @override
  String get notEmailLink => 'メールリンクではありません。';

  @override
  String get checkingAuth => '確認しています';

  @override
  String get authStateFailed => '認証状態を確認できませんでした';

  @override
  String get retry => '再試行';

  @override
  String get startupFailed => '起動に失敗しました';

  @override
  String get startupHint => 'アプリを閉じて、もう一度開いてください。';

  @override
  String get signOut => 'サインアウト';

  @override
  String get add => '追加';

  @override
  String get offlineBanner => 'オフラインです。保存は接続後に送られます。';

  @override
  String get searchTitle => 'タイトルで検索';

  @override
  String get loadFailed => '読み込みに失敗しました';

  @override
  String get emptyTodos => 'まだ TODO がありません';

  @override
  String get emptyHint => '右下のボタンで追加します。';

  @override
  String get filteredEmpty => '該当する TODO がありません';

  @override
  String completeSemantic(String title) {
    return '$titleを完了にする';
  }

  @override
  String get edit => '編集';

  @override
  String get delete => '削除';

  @override
  String get signOutTitle => 'サインアウトしますか';

  @override
  String get signOutBody => 'この端末のサインインを終了します。';

  @override
  String get cancel => 'キャンセル';

  @override
  String get saveFailed => '保存できませんでした。通信を確認して、もう一度試してください。';

  @override
  String dueOverdue(String date) {
    return '期限 $date・期限切れ';
  }

  @override
  String dueOn(String date) {
    return '期限 $date';
  }

  @override
  String get deleteTitle => '削除しますか';

  @override
  String deleteBody(String title) {
    return '「$title」を削除します。';
  }

  @override
  String deletedBody(String title) {
    return '「$title」を削除しました';
  }

  @override
  String get undo => '元に戻す';

  @override
  String get dueSortNote => '期限がない項目は末尾です。';

  @override
  String get filterAll => 'すべて';

  @override
  String get filterIncomplete => '未完了';

  @override
  String get filterComplete => '完了';

  @override
  String get sortMenu => '並び替え';

  @override
  String get sortCreated => '作成日';

  @override
  String get sortDue => '期限';

  @override
  String get sortTitle => 'タイトル';

  @override
  String get sortCreatedLabel => '作成日が新しい順';

  @override
  String get sortDueLabel => '期限が近い順';

  @override
  String get sortTitleLabel => 'タイトル順';

  @override
  String get addTodo => 'TODO を追加';

  @override
  String get editTodo => 'TODO を編集';

  @override
  String get titleLabel => 'タイトル';

  @override
  String get noDue => '期限なし';

  @override
  String get pickDate => '日付';

  @override
  String get clear => 'クリア';

  @override
  String get save => '保存';

  @override
  String get titleRequired => 'タイトルを入力してください。';

  @override
  String get linkExpired => 'リンクの有効期限が切れています。もう一度送信してください。';

  @override
  String get linkInvalid => 'リンクが無効です。もう一度送信してください。';

  @override
  String get userDisabled => 'このユーザーは無効になっています。';

  @override
  String get signInFailed => 'サインインに失敗しました。';

  @override
  String get pendingEmailMissing => '送信先のメールアドレスがこの端末にありません。同じ端末でもう一度送信してください。';

  @override
  String get notificationTitle => 'TODO の期限';

  @override
  String notificationBody(String title) {
    return '「$title」の期限です';
  }

  @override
  String get notificationChannel => '期限';

  @override
  String get notificationChannelDescription => 'TODO の期限を知らせます';
}
