import 'package:flutter/material.dart';

class LanguagProvider extends ChangeNotifier {
  Locale _currentLocale = const Locale('en');
  Locale get currentLocale => _currentLocale;
  void toggelLanguge() {
    if (_currentLocale.languageCode == 'en') {
      _currentLocale = Locale('ar');
    } else {
      _currentLocale = Locale('en');
    }
    notifyListeners();
  }
}
