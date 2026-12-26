import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wallet_unsaac/core/theme/theme_state.dart';
import 'package:wallet_unsaac/core/theme/theme_preferences.dart';

/// Cubit que gestiona el tema de la aplicación.
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit({
    this.initialMode = ThemeMode.system,
    this.preferences,
  }) : super(ThemeState(mode: initialMode));

  final ThemeMode initialMode;
  final ThemePreferences? preferences;

  static const Color _defaultSeed = Color(0xFF7A1F2B);

  /// Cuenta con sesión iniciada; null si no hay sesión.
  String? _userId;

  /// Recorre los modos claro → oscuro → sistema → claro.
  Future<void> toggle() async {
    final ThemeMode nextMode;

    switch (state.mode) {
      case ThemeMode.light:
        nextMode = ThemeMode.dark;
        break;
      case ThemeMode.dark:
        nextMode = ThemeMode.system;
        break;
      case ThemeMode.system:
        nextMode = ThemeMode.light;
        break;
    }

    await setMode(nextMode);
  }

  /// Cambia el tema y guarda la selección (si hay preferencias).
  Future<void> setMode(ThemeMode mode) async {
    emit(state.copyWith(mode: mode));
    await preferences?.saveMode(mode);
  }

  /// Regresa al tema del sistema.
  Future<void> useSystemMode() async {
    await setMode(ThemeMode.system);
  }

  /// Aplica el color de la cuenta; sin sesión vuelve al granate.
  void useUser(String? userId) {
    _userId = userId;
    final Color? saved = userId == null
        ? null
        : preferences?.loadSeedColor(userId);
    emit(state.copyWith(seedColor: saved ?? _defaultSeed));
  }

  /// Cambia el color semilla y lo guarda para la cuenta actual.
  Future<void> setSeedColor(Color color) async {
    emit(state.copyWith(seedColor: color));
    final String? userId = _userId;
    if (userId != null) {
      await preferences?.saveSeedColor(userId, color);
    }
  }
}
