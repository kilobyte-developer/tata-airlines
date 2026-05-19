import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppProvider extends ChangeNotifier {

  double delaySeconds = 5;

  String selectedDevice = "";

  AppProvider() {
    loadSettings();
  }

  Future<void> updateDelay(
      double value) async {

    delaySeconds = value;

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setInt(
      'delaySeconds',
      value.toInt(),
    );

    notifyListeners();
  }

  Future<void> setSelectedDevice(
      String deviceName) async {

    selectedDevice = deviceName;

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setString(
      'selectedDevice',
      deviceName,
    );

    notifyListeners();
  }

  Future<void> loadSettings() async {

    final prefs =
        await SharedPreferences.getInstance();

    delaySeconds =
    prefs.getInt(
          'delaySeconds',
        )?.toDouble() ??
        5;

    selectedDevice =
        prefs.getString(
              'selectedDevice',
            ) ??
            "";

    notifyListeners();
  }
}