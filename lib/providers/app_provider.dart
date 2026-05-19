import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppProvider extends ChangeNotifier {

  static const platform =
      MethodChannel(
    'tata_airlines/bluetooth',
  );

  double delaySeconds = 5;

  String selectedDevice = "";

  String selectedAudioPath = "";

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

    await platform.invokeMethod(
      'updateDelay',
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

    await platform.invokeMethod(
      'updateSelectedDevice',
      deviceName,
    );

    notifyListeners();
  }

  Future<void> setAudioPath(
      String path) async {

    selectedAudioPath = path;

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setString(
      'selectedAudioPath',
      path,
    );

    await platform.invokeMethod(
      'saveAudioPath',
      path,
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

    selectedAudioPath =
        prefs.getString(
              'selectedAudioPath',
            ) ??
            "";

    notifyListeners();
  }
}