# MediAlert Senior — Salud Digital del Adulto Mayor

Aplicación móvil desarrollada en Flutter con arquitectura limpia por características (*feature-first*), gestión de estado mediante **BLoC/Cubit**, navegación declarativa con **GoRouter** y persistencia en tiempo real con **Firebase Authentication** y **Cloud Firestore**.

## Características principales y cumplimiento normativo
* **Agenda de citas médicas (RF05–RF07):** Registro, edición y eliminación confirmada de citas con validación de fechas futuras y contextualización local (C. S. Wanchaq, EsSalud Adolfo Guevara Velasco, CIAM Cusco).
* **Control de medicamentos y tomas (RF09–RF18):** Gestión de tratamientos con frecuencias de 8, 12 y 24 horas, registro de tomas y cálculo de adherencia semanal.
* **Tablero accesible (RF20, C3):** Resumen de próxima cita, medicamento pendiente y gráfica semanal de adherencia (`fl_chart`) acompañada de alternativa textual para lectores de pantalla.
* **Accesibilidad Nivel AA (RNF01–RNF05, RF21–RF22):**
  * Paleta institucional de alto contraste (`#015364` sobre `#F8F8FF`, ratio > 8.6:1).
  * Tipografía base $\ge 18\text{ sp}$ con escalado dinámico en tres niveles desde **Ajustes**.
  * Áreas táctiles mínimas de $56\text{ dp}$ en botones principales.
  * Modo de **Alto contraste** activable en tiempo real.
* **Ética y privacidad (RF28, RNF14–RNF16):** Aviso permanente sobre los límites de uso (no diagnostica ni modifica dosis) y aislamiento estricto de datos por `uid` en Firestore sin almacenamiento de DNI ni historias clínicas.

## Requisitos previos
* Flutter SDK (versión estable con Dart 3)
* Node.js y Firebase CLI (`npm install -g firebase-tools`) para ejecutar los emuladores locales.

## Ejecución y pruebas

1. **Instalar dependencias:**
   ```bash
   flutter pub get