import 'package:flutter/services.dart';

class MacToolbar {
  static const MethodChannel _channel =
      MethodChannel('app/login');

  static Future<void> updateTitle(String title) async {
    await _channel.invokeMethod(
      'updatePageTitle',
      title,
    );
  }
}