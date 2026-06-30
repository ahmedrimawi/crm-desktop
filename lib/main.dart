
import 'package:flutter/material.dart';
import 'package:flutter_frontend/services/login_screen.dart';
import 'package:window_manager/window_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await windowManager.ensureInitialized();

  WindowOptions windowOptions = const WindowOptions(
    center: true,
    skipTaskbar: false,
    title: 'My Application',
  );

  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.maximize();
    await windowManager.setMinimumSize(const Size(900, 600));
    await windowManager.show();
    await windowManager.focus();
  });

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: Color(0xFFF4F4F4),
      debugShowCheckedModeBanner: false,
      title: 'Dashboard App',
      home: LoginScreen(),
      // home: DashboardScreen(),
    );
  }
}