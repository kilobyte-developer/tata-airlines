import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import 'providers/app_provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await [
    Permission.bluetooth,
    Permission.bluetoothConnect,
    Permission.bluetoothScan,
  ].request();

  runApp(
    ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: const TataAirlinesApp(),
    ),
  );
}

class TataAirlinesApp extends StatelessWidget {
  const TataAirlinesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tata Airlines',
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}