import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todo/core/env/app_env.dart';
import 'package:flutter_todo/core/firebase/crash_reporting.dart';

void main() {
  test('local では Crashlytics へ送らない', () {
    expect(crashReportsEnabled(AppEnv.local), isFalse);
    expect(crashReportsEnabled(AppEnv.develop), isTrue);
    expect(crashReportsEnabled(AppEnv.staging), isTrue);
    expect(crashReportsEnabled(AppEnv.production), isTrue);
  });
}
