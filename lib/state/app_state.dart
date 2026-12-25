import 'package:flutter/material.dart';

enum AppLanguage { en, km, fr }

class AppState extends ChangeNotifier {
  AppLanguage _currentLanguage = AppLanguage.en;

  AppLanguage get currentLanguage => _currentLanguage;

  String get language {
    switch (_currentLanguage) {
      case AppLanguage.km:
        return 'km';
      case AppLanguage.fr:
        return 'fr';
      default:
        return 'en';
    }
  }

  void setLanguage(AppLanguage language) {
    if (_currentLanguage != language) {
      _currentLanguage = language;
      notifyListeners();
    }
  }
}
