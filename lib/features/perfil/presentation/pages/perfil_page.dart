import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/accesibilidad_cubit.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../firebase_bootstrap.dart';
import '../../../auth/presentation/bloc/sesion_bloc.dart';
import '../../../auth/presentation/bloc/sesion_event.dart';
import '../../../auth/presentation/bloc/sesion_state.dart';

/// Pantalla de Ajustes y Perfil de MediAlert Senior (RF21, RF22, RNF20).
class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key, required this.resultadoFirebase});

  final ResultadoFirebase resultadoFirebase;

  Future<void> _cerrarSesion(BuildContext context) async {
    final respuesta = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text(
          '¿Quieres cerrar la sesión? Podrás volver a ingresar con tus '
          'credenciales.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );
    if ((respuesta ?? false) && context.mounted) {
      context.read<SesionBloc>().add(const CerrarSesion());
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: BlocBuilder<SesionBloc, SesionState>(
        builder: (context, estado) {
          final usuario = estado is SesionConUsuario ? estado.usuario : null;
          return BlocBuilder<AccesibilidadCubit, EstadoAccesibilidad>(
            builder: (context, estadoAcc) {
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: tema.colorScheme.primaryContainer,
                            child: Text(
                              usuario?.iniciales ?? '?',
                              style: tema.textTheme.titleLarge?.copyWith(
                                color: tema.colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  usuario?.nombre ?? 'Sin sesión',
                                  style: tema.textTheme.titleMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  usuario?.correo ??
                                      'Inicia sesión para continuar',
                                  style: tema.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // RF21: Ajustar tamaño de texto entre tres tamaños con vista previa
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tamaño de letra',
                            style: tema.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Vista previa del texto en pantalla',
                            style: tema.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 12),
                          SegmentedButton<double>(
                            segments: const [
                              ButtonSegment<double>(
                                value: 1.0,
                                label: Text(
                                  'A',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                              ButtonSegment<double>(
                                value: 1.25,
                                label: Text(
                                  'A',
                                  style: TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              ButtonSegment<double>(
                                value: 1.5,
                                label: Text(
                                  'A',
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                            selected: {estadoAcc.escalaTexto},
                            onSelectionChanged: (seleccion) {
                              context
                                  .read<AccesibilidadCubit>()
                                  .cambiarEscalaTexto(seleccion.first);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // RF22: Modo de alto contraste
                  Card(
                    child: SwitchListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      title: Text(
                        'Alto contraste',
                        style: tema.textTheme.titleMedium,
                      ),
                      subtitle: const Text(
                        'Refuerza bordes y colores para baja visión',
                      ),
                      value: estadoAcc.altoContraste,
                      onChanged: (valor) {
                        context
                            .read<AccesibilidadCubit>()
                            .alternarAltoContraste(valor);
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  // RNF20: Idioma preparado para futura traducción al quechua
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.language),
                      title: Text(
                        'Idioma',
                        style: tema.textTheme.titleMedium,
                      ),
                      subtitle: const Text('Español · Quechua pronto'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: ListTile(
                      leading: Icon(
                        resultadoFirebase.inicializado
                            ? Icons.cloud_done
                            : Icons.cloud_off,
                        color: resultadoFirebase.inicializado
                            ? AppTheme.verdeConfirmar
                            : AppTheme.ambarAvisoTexto,
                      ),
                      title: const Text('Estado de Firebase'),
                      subtitle: Text(
                        resultadoFirebase.detalle == null
                            ? resultadoFirebase.mensaje
                            : '${resultadoFirebase.mensaje}\n'
                                '${resultadoFirebase.detalle}',
                      ),
                      isThreeLine: resultadoFirebase.detalle != null,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'MediAlert Senior · Cusco',
                            style: tema.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Salud Digital del Adulto Mayor\n'
                            'Proyecto RSU · SIS048 · Unidad III\n'
                            'Universidad Andina del Cusco\n'
                            'Versión 1.0.0 (Guía 10 · Firestore)',
                            style: tema.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  OutlinedButton.icon(
                    onPressed: usuario == null
                        ? null
                        : () => _cerrarSesion(context),
                    icon: const Icon(Icons.logout),
                    label: const Text('Cerrar sesión'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.rojoCancelar,
                      side: const BorderSide(
                        color: AppTheme.rojoCancelar,
                        width: 1.5,
                      ),
                      minimumSize: const Size(64, 56),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}