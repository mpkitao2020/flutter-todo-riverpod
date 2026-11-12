import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_todo/features/todos/domain/due_notification_time.dart';
import 'package:flutter_todo/features/todos/domain/todo.dart';
import 'package:flutter_todo/l10n/app_localizations.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// 期限の通知を端末に予約する。
abstract class DueNotificationScheduler {
  Future<void> apply(List<Todo> todos, DateTime now);
}

class LocalDueNotificationScheduler implements DueNotificationScheduler {
  LocalDueNotificationScheduler({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  var _ready = false;
  final _scheduled = <String>{};

  @override
  Future<void> apply(List<Todo> todos, DateTime now) async {
    await _ensureReady();
    final ids = todos.map((todo) => todo.id).toSet();
    for (final gone in _scheduled.difference(ids).toList()) {
      await _plugin.cancel(id: _notificationId(gone));
      _scheduled.remove(gone);
    }
    for (final todo in todos) {
      final when = dueNotificationTime(todo, now);
      await _plugin.cancel(id: _notificationId(todo.id));
      if (when == null) {
        _scheduled.remove(todo.id);
        continue;
      }
      final tokyo = tz.getLocation('Asia/Tokyo');
      final messages = _notificationMessages();
      await _plugin.zonedSchedule(
        id: _notificationId(todo.id),
        title: messages.notificationTitle,
        body: messages.notificationBody(todo.title),
        scheduledDate: tz.TZDateTime(
          tokyo,
          when.year,
          when.month,
          when.day,
          when.hour,
          when.minute,
        ),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            'todo_due',
            messages.notificationChannel,
            channelDescription: messages.notificationChannelDescription,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
      _scheduled.add(todo.id);
    }
  }

  Future<void> _ensureReady() async {
    if (_ready) {
      return;
    }
    tz_data.initializeTimeZones();
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );
    await _plugin.initialize(settings: settings);
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    await _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);
    _ready = true;
  }
}

@visibleForTesting
int notificationIdForTodo(String id) => _notificationId(id);

int _notificationId(String id) => id.hashCode & 0x7fffffff;

/// 通知には画面がないので、端末の言語が英語のときだけ英語にする。
AppLocalizations _notificationMessages() {
  final code = PlatformDispatcher.instance.locale.languageCode;
  if (code == 'en') {
    return lookupAppLocalizations(const Locale('en'));
  }
  return lookupAppLocalizations(const Locale('ja'));
}
