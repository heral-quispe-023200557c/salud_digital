# ADR 0004: Persistencia en tiempo real y aislamiento por usuario en Cloud Firestore

## Estado
Aceptado

## Contexto
La aplicación **MediAlert Senior** requiere almacenar citas médicas, medicamentos y registros de tomas de adultos mayores con sincronización en tiempo real, soporte offline básico y aislamiento estricto de datos personales en salud (RNF14, RNF15). Además, debe permitir ejecutar pruebas automatizadas sin depender de conexión a red ni credenciales productivas.

## Decisión
1. **Inyección de repositorios en la raíz (`AppSalud`):** Se mantienen interfaces de dominio (`CitasRepository`, `MedicamentosRepository`, `TomasRepository`) implementadas tanto en memoria (para pruebas de widgets, BLoC y demostración offline) como en Cloud Firestore (`FirestoreCitasRepository`, `FirestoreMedicamentosRepository`, `FirestoreTomasRepository`).
2. **Estructura jerárquica por usuario:** Todos los documentos se almacenan bajo `usuarios/{uid}/citas`, `usuarios/{uid}/medicamentos` y `usuarios/{uid}/tomas`.
3. **Reglas de seguridad (`firestore.rules`):** Se exige autenticación (`request.auth != null`), coincidencia exacta de propietario (`request.auth.uid == uid`), validación de tipos de datos, límites de longitud de texto y frecuencias válidas (`8`, `12` o `24` horas).
4. **Reactividad con Streams:** Los BLoC se suscriben al método `watch()` (`snapshots()` de Firestore ordenado por fecha/hora), evitando recargas manuales tras operaciones CRUD.

## Consecuencias
* **Positivas:** Cero acceso cruzado entre cuentas; las 57 pruebas unitarias y de widgets se ejecutan de forma determinista en segundos; la interfaz refleja altas, ediciones y eliminaciones al instante.
* **Negativas / Riesgos:** Requiere índices compuestos en `firestore.indexes.json` cuando se combinan filtros y ordenamientos, y exige mantener sincronizados los esquemas entre los modelos Dart y `firestore.rules`.