import 'package:flutter/material.dart';
import 'package:flutter_biometria_ios/biometric_auth.dart';

class BiometricButton extends StatefulWidget {
  const BiometricButton({Key? key}) : super(key: key);

  @override
  _BiometricButtonState createState() => _BiometricButtonState();
}

class _BiometricButtonState extends State<BiometricButton> {
  String _message = 'Presiona el botón para autenticar';

  void _authenticate() async {
    final response = await BiometricAuth.authenticate();

    setState(() {
      switch (response['status']) {
        case 'SUCCESS':
          _message = 'Autenticación exitosa';
          break;
        case 'FAILED':
          _message = 'Huella incorrecta. Intenta de nuevo.';
          break;
        case 'ERROR':
          _message =
              'Error en biometría: Código ${response['code']}, ${response['message']}';
          break;
        default:
          _message = 'Respuesta desconocida';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Text(_message),
      const SizedBox(height: 20),
      ElevatedButton(
        onPressed: _authenticate,
        child: const Text('Autenticar con huella'),
      ),
    ]);
  }
}
