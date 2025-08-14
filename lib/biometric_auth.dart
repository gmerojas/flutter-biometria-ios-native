// import 'package:flutter/services.dart';

// class BiometricAuth {
//   static const MethodChannel _channel = MethodChannel('com.tuempresa.biometria');

//   static Future<bool> authenticate() async {
//     try {
//       final bool result = await _channel.invokeMethod('authenticate');
//       return result;
//     } on PlatformException catch (e) {
//       print("Error en autenticación biométrica: ${e.message}");
//       return false;
//     }
//   }
// }

import 'package:flutter/services.dart';

class BiometricAuth {
  static const MethodChannel _channel = MethodChannel('com.tuempresa.biometria');

  static Future<Map<String, dynamic>> authenticate() async {
    try {
      // Invoca el método nativo "authenticate"
      final Map<dynamic, dynamic> result =
          await _channel.invokeMethod('authenticate');

      // Convierte el resultado dinámico a Map<String, dynamic> para facilitar el manejo
      return Map<String, dynamic>.from(result);
    } on PlatformException catch (e) {
      // En caso de error en la comunicación o nativo, retorna un mapa con error
      return {
        "status": "ERROR",
        "code": e.code,
        "message": e.message ?? "Error desconocido"
      };
    }
  }
}
