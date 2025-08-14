import Flutter
import UIKit
import LocalAuthentication

@main
@objc class AppDelegate: FlutterAppDelegate {
  
  private let biometricChannelName = "com.tuempresa.biometria"
  
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    
    if let controller = window?.rootViewController as? FlutterViewController {
      let biometricChannel = FlutterMethodChannel(name: biometricChannelName, binaryMessenger: controller.binaryMessenger)
      
      biometricChannel.setMethodCallHandler { [weak self] (call, result) in
        guard call.method == "authenticate" else {
          result(FlutterMethodNotImplemented)
          return
        }
        self?.authenticateWithBiometrics2(result: result)
      }
    }
    
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func authenticateWithBiometrics2(result: @escaping FlutterResult) {
    let context = LAContext()
    var authError: NSError?

    if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &authError) {
        let reason = "Autentícate con tu huella digital"
        context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, evaluateError in
            DispatchQueue.main.async {
                if success {
                    // Éxito en la autenticación
                    result(["status": "SUCCESS"])
                } else {
                    // Hubo un error o fallo en autenticación
                    if let laError = evaluateError as? LAError {
                        switch laError.code {
                        case .authenticationFailed:
                            // Huella incorrecta (fallo)
                            result(["status": "FAILED"])
                        default:
                            // Otros errores (cancelación, bloqueo, no configurado, etc.)
                            result([
                                "status": "ERROR",
                                "code": laError.code.rawValue,
                                "message": laError.localizedDescription
                            ])
                        }
                    } else {
                        // Error desconocido
                        result([
                            "status": "ERROR",
                            "code": -1,
                            "message": evaluateError?.localizedDescription ?? "Error desconocido"
                        ])
                    }
                }
            }
        }
    } else {
        // Biometría no disponible o no configurada
        let code = authError?.code ?? -1
        let message = authError?.localizedDescription ?? "Biometría no disponible"
        result([
            "status": "ERROR",
            "code": code,
            "message": message
        ])
    }
}

  
  private func authenticateWithBiometrics(result: @escaping FlutterResult) {
    let context = LAContext()
    var authError: NSError?

    // Comprobar si está disponible la biometría
    if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &authError) {
      let reason = "Autentícate con tu huella digital"
      context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, evaluateError in
        DispatchQueue.main.async {
          if success {
            result(true) // autenticación exitosa
          } else {
            result(false) // autenticación fallida o cancelada
          }
        }
      }
    } else {
      // Biometría no disponible o no configurada
      result(false)
    }
  }
}
