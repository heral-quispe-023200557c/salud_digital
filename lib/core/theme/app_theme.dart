import 'package:flutter/material.dart';

/// Tema accesible de MediAlert Senior (Nivel AA, textos >= 18 sp, botones >= 56 dp).
class AppTheme {
  const AppTheme._();

  static const Color primario = Color(0xFF015364); // Contraste 8.67:1
  static const Color fondoClaro = Color(0xFFF8F8FF); // Contraste 13.88:1
  static const Color verdeConfirmar = Color(0xFF047857); // Contraste 5.48:1
  static const Color rojoCancelar = Color(0xFFB91C1C); // Contraste 6.47:1
  static const Color ambarAvisoFondo = Color(0xFFFEF3C7);
  static const Color ambarAvisoTexto = Color(0xFF92400E);

  static ThemeData get claro => _tema(Brightness.light);

  static ThemeData get oscuro => _tema(Brightness.dark);

  static ThemeData get altoContrasteClaro =>
      _tema(Brightness.light, contraste: 1.0);

  static ThemeData get altoContrasteOscuro =>
      _tema(Brightness.dark, contraste: 1.0);

  static ThemeData _tema(
    Brightness brillo, {
    double contraste = 0.0,
  }) {
    final esClaro = brillo == Brightness.light;
    final esAltoContraste = contraste >= 1.0;

    final esquemaBase = ColorScheme.fromSeed(
      seedColor: primario,
      brightness: brillo,
      contrastLevel: contraste,
    );

    final esquema = esClaro
        ? esquemaBase.copyWith(
            primary: esAltoContraste ? Colors.black : primario,
            onPrimary: Colors.white,
            secondary: verdeConfirmar,
            onSecondary: Colors.white,
            error: rojoCancelar,
            onError: Colors.white,
            surface: esAltoContraste ? Colors.white : fondoClaro,
          )
        : esquemaBase;

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: esquema,
    );

    final tipografia = base.textTheme.copyWith(
      headlineSmall: base.textTheme.headlineSmall?.copyWith(
        fontSize: 26,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: base.textTheme.titleMedium?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: base.textTheme.bodyLarge?.copyWith(
        fontSize: 18,
        height: 1.4,
      ),
      bodyMedium: base.textTheme.bodyMedium?.copyWith(
        fontSize: 18,
        height: 1.4,
      ),
      labelLarge: base.textTheme.labelLarge?.copyWith(
        fontSize: 19,
        fontWeight: FontWeight.w700,
      ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: esquema.surface,
      textTheme: tipografia,
      appBarTheme: AppBarTheme(
        backgroundColor: esquema.primary,
        foregroundColor: esquema.onPrimary,
        centerTitle: false,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: esquema.onPrimary,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: esClaro ? Colors.white : esquema.surfaceContainerHighest,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 56), // RNF02: altura recomendada 56 dp
          textStyle: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 52), // RNF02: >= 48 dp
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: esquema.primary,
        foregroundColor: esquema.onPrimary,
      ),
    );
  }
}