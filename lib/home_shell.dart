import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/widgets/aviso_configuracion.dart';
import 'core/widgets/aviso_limites_uso.dart';
import 'firebase_bootstrap.dart';

/// Barra inferior compartida por las rutas protegidas de MediAlert Senior.
class HomeShell extends StatelessWidget {
  const HomeShell({
    super.key,
    required this.ubicacion,
    required this.child,
    required this.resultadoFirebase,
  });

  final String ubicacion;
  final Widget child;
  final ResultadoFirebase resultadoFirebase;

  static const _rutas = [
    '/tablero',
    '/citas',
    '/medicamentos',
    '/perfil',
  ];

  int get _indice {
    final indice = _rutas.indexOf(ubicacion);
    return indice < 0 ? 0 : indice;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          if (!resultadoFirebase.inicializado)
            AvisoConfiguracion(
              mensaje: resultadoFirebase.mensaje,
              detalle: resultadoFirebase.detalle,
            ),
          const AvisoLimitesUso(),
          Expanded(child: child),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        height: 76,
        selectedIndex: _indice,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (indice) => context.go(_rutas[indice]),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.today_outlined, size: 28),
            selectedIcon: Icon(Icons.today, size: 28),
            label: 'Hoy',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_outlined, size: 28),
            selectedIcon: Icon(Icons.event, size: 28),
            label: 'Citas',
          ),
          NavigationDestination(
            icon: Icon(Icons.medication_outlined, size: 28),
            selectedIcon: Icon(Icons.medication, size: 28),
            label: 'Medicinas',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined, size: 28),
            selectedIcon: Icon(Icons.settings, size: 28),
            label: 'Ajustes',
          ),
        ],
      ),
    );
  }
}