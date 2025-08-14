import 'package:flutter/material.dart';
import 'package:flutter_biometria_ios/biometric_auth.dart';

class BiometricButton extends StatefulWidget {
  const BiometricButton({super.key});

  @override
  _BiometricButtonState createState() => _BiometricButtonState();
}

class _BiometricButtonState extends State<BiometricButton> {
  String _message = 'Presiona el botón para autenticar';

  void _authenticate() async {
    bool authenticated = await BiometricAuth.authenticate();
    setState(() {
      _message =
          authenticated ? 'Autenticación exitosa' : 'Falló la autenticación';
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