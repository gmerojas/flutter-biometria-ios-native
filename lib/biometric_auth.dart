import 'package:flutter/services.dart';

class BiometricAuth {
  static const MethodChannel _channel = MethodChannel('com.tuempresa.biometria');

  static Future<bool> authenticate() async {
    try {
      final bool result = await _channel.invokeMethod('authenticate');
      return result;
    } on PlatformException catch (e) {
      print("Error en autenticación biométrica: ${e.message}");
      return false;
    }
  }
}