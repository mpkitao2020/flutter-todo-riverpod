import 'package:flutter/material.dart';

/// Material 3 のテーマ。色は環境では分けない。
class AppTheme {
  const AppTheme._();

  static const _seed = Color(0xFF1565C0);

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: _seed),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _seed,
        brightness: Brightness.dark,
      ),
    );
  }
}
