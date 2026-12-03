
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsModel extends ChangeNotifier {
  SettingsModel(
    this._prefs, {
    required this.dark,
    required this.city,
    this.developerApiHost,
  });

  final SharedPreferencesAsync _prefs;

  bool dark;
  String? city;
  String? developerApiHost;

  Future<void> setDark(bool value) async {
    dark = value;
    notifyListeners();

    await _prefs.setBool('darkMode', value);
  }

  Future<void> setCity(String? value) async {
    city = value;
    notifyListeners();

    if (value == null) {
      await _prefs.remove('cityFilter');
    } else {
      await _prefs.setString('cityFilter', value);
    }
  }

  Future<void> setDeveloperApiHost(String? value) async {
    final host = value?.trim();

    developerApiHost =
        (host == null || host.isEmpty) ? null : host;

    notifyListeners();

    if (developerApiHost == null) {
      await _prefs.remove('developerApiHost');
    } else {
      await _prefs.setString(
        'developerApiHost',
        developerApiHost!,
      );
    }
  }
}
