import 'package:flutter_todo/core/time/clock.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'clock_provider.g.dart';

@Riverpod(keepAlive: true, dependencies: [])
Clock clock(Ref ref) => const SystemClock();
