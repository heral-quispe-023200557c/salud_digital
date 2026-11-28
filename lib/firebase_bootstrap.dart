import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Resultado de intentar inicializar Firebase.
///
/// La app no falla si Firebase no está configurado: informa el estado y sigue
/// funcionando con los repositorios en memoria.
@immutable
class ResultadoFirebase {
  const ResultadoFirebase({
    required this.inicializado,
    required this.mensaje,
    this.detalle,
  });

  final bool inicializado;
  final String mensaje;
  final String? detalle;

  static const ResultadoFirebase noConfigurado = ResultadoFirebase(
    inicializado: false,
    mensaje:
        'Firebase no está configurado. '
        'La app funciona con datos de demostración.',
  );
}

/// Inicializa Firebase y, si se indica `USAR_EMULADOR_FIREBASE=true`,
/// apunta Authentication (9099) y Cloud Firestore (8080) al emulador local.
Future<ResultadoFirebase> inicializarFirebase() async {
  const usarEmulador = bool.fromEnvironment('USAR_EMULADOR_FIREBASE');

  try {
    if (Firebase.apps.isEmpty) {
      if (usarEmulador) {
        await Firebase.initializeApp(
          options: const FirebaseOptions(
            apiKey: 'demo-api-key',
            appId: '1:000000000000:android:0000000000000000',
            messagingSenderId: '000000000000',
            projectId: 'medialert-senior-demo',
          ),
        );
      } else {
        await Firebase.initializeApp();
      }
    }

    if (usarEmulador) {
      final host = !kIsWeb && defaultTargetPlatform == TargetPlatform.android
          ? '10.0.2.2'
          : '127.0.0.1';
      await FirebaseAuth.instance.useAuthEmulator(host, 9099);
      FirebaseFirestore.instance.useFirestoreEmulator(host, 8080);
      return ResultadoFirebase(
        inicializado: true,
        mensaje: 'Emulador Firebase conectado ($host)',
      );
    }

    final proyecto = Firebase.app().options.projectId;
    return ResultadoFirebase(
      inicializado: true,
      mensaje: 'Firebase conectado: $proyecto',
    );
  } on FirebaseException catch (error) {
    return ResultadoFirebase(
      inicializado: false,
      mensaje: 'Firebase no está configurado; se usan datos de demostración.',
      detalle: '${error.code}: ${error.message ?? 'sin detalle'}',
    );
  } catch (error) {
    return ResultadoFirebase(
      inicializado: false,
      mensaje:
          'No se pudo inicializar Firebase; se usan datos de demostración.',
      detalle: error.toString(),
    );
  }
}
