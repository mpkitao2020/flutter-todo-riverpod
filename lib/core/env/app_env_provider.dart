import 'package:flutter_todo/core/env/app_env.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_env_provider.g.dart';

/// 起動中の環境。
///
/// テストと `main` から override できるよう、スコープ対象として宣言する。
@Riverpod(keepAlive: true, dependencies: [])
AppEnv appEnv(Ref ref) => AppEnv.current;
