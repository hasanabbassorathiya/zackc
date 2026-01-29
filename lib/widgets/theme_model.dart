import 'package:cryptoandcoapp/widgets/theme_pref.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ThemeModel extends ChangeNotifier {
  bool _isDark = false;
  ThemePrefs prefs = ThemePrefs();

  bool get isDark => _isDark;

  ThemeModel() {
    _isDark = false;
    prefs = ThemePrefs();
    getPrefs();
  }

  set isDark(bool value) {
    _isDark = value;
    prefs.setTheme(value);
    notifyListeners();
  }

  getPrefs() async {
    _isDark = await prefs.getTheme();
    notifyListeners();
  }
}
