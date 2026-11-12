/// gen-l10n が生成した文言。手で編集しない。
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
  ];

  /// No description provided for @signInLead.
  ///
  /// In ja, this message translates to:
  /// **'パスワードのないメールリンクでサインインします。'**
  String get signInLead;

  /// No description provided for @emailLinkHelp.
  ///
  /// In ja, this message translates to:
  /// **'送信後、受信箱を開き、届いたメールのリンクをこの端末でタップしてください。'**
  String get emailLinkHelp;

  /// No description provided for @emailLabel.
  ///
  /// In ja, this message translates to:
  /// **'メールアドレス'**
  String get emailLabel;

  /// No description provided for @sending.
  ///
  /// In ja, this message translates to:
  /// **'送信しています'**
  String get sending;

  /// No description provided for @sendLink.
  ///
  /// In ja, this message translates to:
  /// **'リンクを送信'**
  String get sendLink;

  /// No description provided for @emulatorLinkHelp.
  ///
  /// In ja, this message translates to:
  /// **'local では、エミュレータの画面に出たリンクを貼り付けます。'**
  String get emulatorLinkHelp;

  /// No description provided for @emailLinkLabel.
  ///
  /// In ja, this message translates to:
  /// **'メールリンク'**
  String get emailLinkLabel;

  /// No description provided for @completeLink.
  ///
  /// In ja, this message translates to:
  /// **'リンクでサインイン'**
  String get completeLink;

  /// No description provided for @invalidEmail.
  ///
  /// In ja, this message translates to:
  /// **'メールアドレスの形式が正しくありません。'**
  String get invalidEmail;

  /// No description provided for @linkSentEmulator.
  ///
  /// In ja, this message translates to:
  /// **'サインイン用のリンクを送信しました。同じ端末で開いてください。'**
  String get linkSentEmulator;

  /// No description provided for @linkSentDevice.
  ///
  /// In ja, this message translates to:
  /// **'サインイン用のリンクを送信しました。受信箱を開き、届いたメールのリンクをこの端末でタップしてください。'**
  String get linkSentDevice;

  /// No description provided for @notEmailLink.
  ///
  /// In ja, this message translates to:
  /// **'メールリンクではありません。'**
  String get notEmailLink;

  /// No description provided for @checkingAuth.
  ///
  /// In ja, this message translates to:
  /// **'確認しています'**
  String get checkingAuth;

  /// No description provided for @authStateFailed.
  ///
  /// In ja, this message translates to:
  /// **'認証状態を確認できませんでした'**
  String get authStateFailed;

  /// No description provided for @retry.
  ///
  /// In ja, this message translates to:
  /// **'再試行'**
  String get retry;

  /// No description provided for @startupFailed.
  ///
  /// In ja, this message translates to:
  /// **'起動に失敗しました'**
  String get startupFailed;

  /// No description provided for @startupHint.
  ///
  /// In ja, this message translates to:
  /// **'アプリを閉じて、もう一度開いてください。'**
  String get startupHint;

  /// No description provided for @signOut.
  ///
  /// In ja, this message translates to:
  /// **'サインアウト'**
  String get signOut;

  /// No description provided for @add.
  ///
  /// In ja, this message translates to:
  /// **'追加'**
  String get add;

  /// No description provided for @offlineBanner.
  ///
  /// In ja, this message translates to:
  /// **'オフラインです。保存は接続後に送られます。'**
  String get offlineBanner;

  /// No description provided for @searchTitle.
  ///
  /// In ja, this message translates to:
  /// **'タイトルで検索'**
  String get searchTitle;

  /// No description provided for @loadFailed.
  ///
  /// In ja, this message translates to:
  /// **'読み込みに失敗しました'**
  String get loadFailed;

  /// No description provided for @emptyTodos.
  ///
  /// In ja, this message translates to:
  /// **'まだ TODO がありません'**
  String get emptyTodos;

  /// No description provided for @emptyHint.
  ///
  /// In ja, this message translates to:
  /// **'右下のボタンで追加します。'**
  String get emptyHint;

  /// No description provided for @filteredEmpty.
  ///
  /// In ja, this message translates to:
  /// **'該当する TODO がありません'**
  String get filteredEmpty;

  /// No description provided for @completeSemantic.
  ///
  /// In ja, this message translates to:
  /// **'{title}を完了にする'**
  String completeSemantic(String title);

  /// No description provided for @edit.
  ///
  /// In ja, this message translates to:
  /// **'編集'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In ja, this message translates to:
  /// **'削除'**
  String get delete;

  /// No description provided for @signOutTitle.
  ///
  /// In ja, this message translates to:
  /// **'サインアウトしますか'**
  String get signOutTitle;

  /// No description provided for @signOutBody.
  ///
  /// In ja, this message translates to:
  /// **'この端末のサインインを終了します。'**
  String get signOutBody;

  /// No description provided for @cancel.
  ///
  /// In ja, this message translates to:
  /// **'キャンセル'**
  String get cancel;

  /// No description provided for @saveFailed.
  ///
  /// In ja, this message translates to:
  /// **'保存できませんでした。通信を確認して、もう一度試してください。'**
  String get saveFailed;

  /// No description provided for @dueOverdue.
  ///
  /// In ja, this message translates to:
  /// **'期限 {date}・期限切れ'**
  String dueOverdue(String date);

  /// No description provided for @dueOn.
  ///
  /// In ja, this message translates to:
  /// **'期限 {date}'**
  String dueOn(String date);

  /// No description provided for @deleteTitle.
  ///
  /// In ja, this message translates to:
  /// **'削除しますか'**
  String get deleteTitle;

  /// No description provided for @deleteBody.
  ///
  /// In ja, this message translates to:
  /// **'「{title}」を削除します。'**
  String deleteBody(String title);

  /// No description provided for @deletedBody.
  ///
  /// In ja, this message translates to:
  /// **'「{title}」を削除しました'**
  String deletedBody(String title);

  /// No description provided for @undo.
  ///
  /// In ja, this message translates to:
  /// **'元に戻す'**
  String get undo;

  /// No description provided for @dueSortNote.
  ///
  /// In ja, this message translates to:
  /// **'期限がない項目は末尾です。'**
  String get dueSortNote;

  /// No description provided for @filterAll.
  ///
  /// In ja, this message translates to:
  /// **'すべて'**
  String get filterAll;

  /// No description provided for @filterIncomplete.
  ///
  /// In ja, this message translates to:
  /// **'未完了'**
  String get filterIncomplete;

  /// No description provided for @filterComplete.
  ///
  /// In ja, this message translates to:
  /// **'完了'**
  String get filterComplete;

  /// No description provided for @sortMenu.
  ///
  /// In ja, this message translates to:
  /// **'並び替え'**
  String get sortMenu;

  /// No description provided for @sortCreated.
  ///
  /// In ja, this message translates to:
  /// **'作成日'**
  String get sortCreated;

  /// No description provided for @sortDue.
  ///
  /// In ja, this message translates to:
  /// **'期限'**
  String get sortDue;

  /// No description provided for @sortTitle.
  ///
  /// In ja, this message translates to:
  /// **'タイトル'**
  String get sortTitle;

  /// No description provided for @sortCreatedLabel.
  ///
  /// In ja, this message translates to:
  /// **'作成日が新しい順'**
  String get sortCreatedLabel;

  /// No description provided for @sortDueLabel.
  ///
  /// In ja, this message translates to:
  /// **'期限が近い順'**
  String get sortDueLabel;

  /// No description provided for @sortTitleLabel.
  ///
  /// In ja, this message translates to:
  /// **'タイトル順'**
  String get sortTitleLabel;

  /// No description provided for @addTodo.
  ///
  /// In ja, this message translates to:
  /// **'TODO を追加'**
  String get addTodo;

  /// No description provided for @editTodo.
  ///
  /// In ja, this message translates to:
  /// **'TODO を編集'**
  String get editTodo;

  /// No description provided for @titleLabel.
  ///
  /// In ja, this message translates to:
  /// **'タイトル'**
  String get titleLabel;

  /// No description provided for @noDue.
  ///
  /// In ja, this message translates to:
  /// **'期限なし'**
  String get noDue;

  /// No description provided for @pickDate.
  ///
  /// In ja, this message translates to:
  /// **'日付'**
  String get pickDate;

  /// No description provided for @clear.
  ///
  /// In ja, this message translates to:
  /// **'クリア'**
  String get clear;

  /// No description provided for @save.
  ///
  /// In ja, this message translates to:
  /// **'保存'**
  String get save;

  /// No description provided for @titleRequired.
  ///
  /// In ja, this message translates to:
  /// **'タイトルを入力してください。'**
  String get titleRequired;

  /// No description provided for @linkExpired.
  ///
  /// In ja, this message translates to:
  /// **'リンクの有効期限が切れています。もう一度送信してください。'**
  String get linkExpired;

  /// No description provided for @linkInvalid.
  ///
  /// In ja, this message translates to:
  /// **'リンクが無効です。もう一度送信してください。'**
  String get linkInvalid;

  /// No description provided for @userDisabled.
  ///
  /// In ja, this message translates to:
  /// **'このユーザーは無効になっています。'**
  String get userDisabled;

  /// No description provided for @signInFailed.
  ///
  /// In ja, this message translates to:
  /// **'サインインに失敗しました。'**
  String get signInFailed;

  /// No description provided for @pendingEmailMissing.
  ///
  /// In ja, this message translates to:
  /// **'送信先のメールアドレスがこの端末にありません。同じ端末でもう一度送信してください。'**
  String get pendingEmailMissing;

  /// No description provided for @notificationTitle.
  ///
  /// In ja, this message translates to:
  /// **'TODO の期限'**
  String get notificationTitle;

  /// No description provided for @notificationBody.
  ///
  /// In ja, this message translates to:
  /// **'「{title}」の期限です'**
  String notificationBody(String title);

  /// No description provided for @notificationChannel.
  ///
  /// In ja, this message translates to:
  /// **'期限'**
  String get notificationChannel;

  /// No description provided for @notificationChannelDescription.
  ///
  /// In ja, this message translates to:
  /// **'TODO の期限を知らせます'**
  String get notificationChannelDescription;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
