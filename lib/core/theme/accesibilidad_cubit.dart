import 'package:flutter_bloc/flutter_bloc.dart';

class EstadoAccesibilidad {
  const EstadoAccesibilidad({
    this.escalaTexto = 1.0,
    this.altoContraste = false,
  });

  final double escalaTexto;
  final bool altoContraste;

  EstadoAccesibilidad copyWith({
    double? escalaTexto,
    bool? altoContraste,
  }) {
    return EstadoAccesibilidad(
      escalaTexto: escalaTexto ?? this.escalaTexto,
      altoContraste: altoContraste ?? this.altoContraste,
    );
  }
}

class AccesibilidadCubit extends Cubit<EstadoAccesibilidad> {
  AccesibilidadCubit() : super(const EstadoAccesibilidad());

  void cambiarEscalaTexto(double escala) {
    emit(state.copyWith(escalaTexto: escala));
  }

  void alternarAltoContraste(bool activo) {
    emit(state.copyWith(altoContraste: activo));
  }
}