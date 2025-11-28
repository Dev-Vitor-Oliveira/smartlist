import 'package:flutter/material.dart';

class ThemeService {
  // Singleton para garantir que só exista uma instância do serviço no app todo
  static final ThemeService _instance = ThemeService._internal();
  factory ThemeService() => _instance;
  ThemeService._internal();

  // O Notifier que vai avisar a main.dart quando mudar
  final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(
    ThemeMode.system,
  );

  // Retorna o modo atual
  ThemeMode get currentThemeMode => themeNotifier.value;

  // Atualiza o tema
  void setTheme(ThemeMode mode) {
    themeNotifier.value = mode;
  }
}
