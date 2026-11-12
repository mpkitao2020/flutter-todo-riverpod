/// gen-l10n が生成した文言。手で編集しない。

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get signInLead => 'Sign in with an email link. No password.';

  @override
  String get emailLinkHelp =>
      'After sending, open your inbox and tap the link on this device.';

  @override
  String get emailLabel => 'Email';

  @override
  String get sending => 'Sending';

  @override
  String get sendLink => 'Send link';

  @override
  String get emulatorLinkHelp =>
      'On local, paste the link shown in the emulator.';

  @override
  String get emailLinkLabel => 'Email link';

  @override
  String get completeLink => 'Sign in with link';

  @override
  String get invalidEmail => 'That email address is not valid.';

  @override
  String get linkSentEmulator =>
      'The sign-in link was sent. Open it on this device.';

  @override
  String get linkSentDevice =>
      'The sign-in link was sent. Open your inbox and tap the link on this device.';

  @override
  String get notEmailLink => 'That is not an email sign-in link.';

  @override
  String get checkingAuth => 'Checking';

  @override
  String get authStateFailed => 'Could not check the sign-in state';

  @override
  String get retry => 'Retry';

  @override
  String get startupFailed => 'The app failed to start';

  @override
  String get startupHint => 'Close the app and open it again.';

  @override
  String get signOut => 'Sign out';

  @override
  String get add => 'Add';

  @override
  String get offlineBanner =>
      'You are offline. Changes will be sent when you reconnect.';

  @override
  String get searchTitle => 'Search by title';

  @override
  String get loadFailed => 'Could not load';

  @override
  String get emptyTodos => 'No TODOs yet';

  @override
  String get emptyHint => 'Add one with the button at the bottom right.';

  @override
  String get filteredEmpty => 'No TODOs match';

  @override
  String completeSemantic(String title) {
    return 'Mark $title complete';
  }

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get signOutTitle => 'Sign out?';

  @override
  String get signOutBody => 'End the sign-in on this device.';

  @override
  String get cancel => 'Cancel';

  @override
  String get saveFailed =>
      'Could not save. Check the connection and try again.';

  @override
  String dueOverdue(String date) {
    return 'Due $date, overdue';
  }

  @override
  String dueOn(String date) {
    return 'Due $date';
  }

  @override
  String get deleteTitle => 'Delete?';

  @override
  String deleteBody(String title) {
    return 'Delete \"$title\".';
  }

  @override
  String deletedBody(String title) {
    return 'Deleted \"$title\"';
  }

  @override
  String get undo => 'Undo';

  @override
  String get dueSortNote => 'Items without a due date stay at the end.';

  @override
  String get filterAll => 'All';

  @override
  String get filterIncomplete => 'Open';

  @override
  String get filterComplete => 'Done';

  @override
  String get sortMenu => 'Sort';

  @override
  String get sortCreated => 'Created';

  @override
  String get sortDue => 'Due date';

  @override
  String get sortTitle => 'Title';

  @override
  String get sortCreatedLabel => 'Newest first';

  @override
  String get sortDueLabel => 'Soonest due date';

  @override
  String get sortTitleLabel => 'Title';

  @override
  String get addTodo => 'Add TODO';

  @override
  String get editTodo => 'Edit TODO';

  @override
  String get titleLabel => 'Title';

  @override
  String get noDue => 'No due date';

  @override
  String get pickDate => 'Date';

  @override
  String get clear => 'Clear';

  @override
  String get save => 'Save';

  @override
  String get titleRequired => 'Enter a title.';

  @override
  String get linkExpired => 'The link has expired. Send it again.';

  @override
  String get linkInvalid => 'The link is invalid. Send it again.';

  @override
  String get userDisabled => 'This user is disabled.';

  @override
  String get signInFailed => 'Sign-in failed.';

  @override
  String get pendingEmailMissing =>
      'This device does not have the email address. Send the link again on this device.';

  @override
  String get notificationTitle => 'TODO due';

  @override
  String notificationBody(String title) {
    return '\"$title\" is due';
  }

  @override
  String get notificationChannel => 'Due dates';

  @override
  String get notificationChannelDescription =>
      'Notifies you when a TODO is due';
}
