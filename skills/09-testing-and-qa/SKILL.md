# Skill 09: Testing y QA

## 1. Objetivo
Verificar de forma objetiva, reproducible y honesta el funcionamiento de GeoExplore mediante pruebas unitarias (`flutter test`), análisis estático (`flutter analyze`), conteo de líneas R8 y pruebas manuales de todos los escenarios límite (R5, R6, R7).

## 2. Responsabilidades
- Crear y mantener pruebas unitarias reales en `test/` (`country_model_test.dart`, servicio/provider opcionales, y reemplazo/ajuste de `widget_test.dart`).
- Ejecutar la batería de QA manual en emulador o dispositivo físico (sin internet, reintento, búsqueda sin resultados, validaciones de formulario, persistencia en frío).
- Mantener o ejecutar el script verificador `check_geo_explore.sh` (fuera de `geo_explore` o sin subir basura al repo final).

## 3. Cuándo utilizarlo
- En Pasos 11, 12 y 13 de `proceso.md`.
- Después de fusionar cada PR recibido en `geo_explore` (Paso 14b).
- Antes de publicar la versión final o compilar el APK Release (Paso 15).

## 4. Contexto y archivos que debe consultar
- [`docs/project/TESTING_STRATEGY.md`](../../docs/project/TESTING_STRATEGY.md)
- [`docs/project/REQUIREMENTS.md`](../../docs/project/REQUIREMENTS.md)
- [`docs/project/QUALITY_STANDARDS.md`](../../docs/project/QUALITY_STANDARDS.md)
- [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md) (Pasos 11–13)

## 5. Procedimiento operativo
1. Revisar `test/widget_test.dart` generado por `flutter create` y actualizarlo o reemplazarlo para que pruebe un widget real de GeoExplore (no `MyApp` contador).
2. Implementar `test/country_model_test.dart` cubriendo:
   - Parseo completo con esquema real de la API.
   - Campos `null` o faltantes (`capital`, `languages`, `currencies`, `population`) sin excepción.
   - `toJson()`.
3. (Recomendado) Añadir pruebas unitarias para `CountryService` (`MockClient`) y `FavoritesProvider` (`SharedPreferences.setMockInitialValues`).
4. Ejecutar `flutter analyze` y `flutter test` y capturar la salida exacta.
5. Ejecutar auditoría de líneas en `lib/screens/*.dart` (`wc -l`).
6. Guiar/verificar pruebas manuales en `flutter run`: modo avión → `ErrorView`, reconectar + `"Reintentar"` → carga exitosa, búsqueda `"zzzzz"` → estado vacío, formulario vacío/`"a"`/`"123"` → errores rojos, cierre total app → persistencia favoritos.

## 6. Herramientas y comandos permitidos
- `flutter test`, `flutter analyze`, `flutter run`, `wc -l lib/screens/*.dart`.
- Ejecución del script `check_geo_explore.sh` (en `Actividad_int_1/`).

## 7. Archivos que puede modificar
- En `geo_explore`: `test/*.dart` (y correcciones en `lib/` si se detecta un bug real).
- En `DES_APLIC_MOVIL`: `docs/project/TASKS.md`, `docs/continuity/SESSION_LOG.md`, y opcionalmente `Actividad_int_1/check_geo_explore.sh` si el usuario solicita crear el script auditor.

## 8. Entregables
- Suite `test/` pasando al 100% (`flutter test`).
- Reporte real de `flutter analyze`, conteo de líneas R8 y matriz de pruebas manuales ejecutadas.

## 9. Criterios de aceptación
- `flutter test` pasa al 100% tras el último cambio (0 tests fallidos o saltados sin justificar).
- `flutter analyze` devuelve 0 advertencias.
- Todas las pantallas `< 250` líneas.
- Todos los comportamientos R5–R7 comprobados sin crash.

## 10. Validaciones
- Re-ejecutar `flutter analyze` y `flutter test` después de cualquier corrección antes de cerrar.

## 11. Restricciones
- **Regla absoluta:** Nunca afirmar que `flutter test` o las pruebas manuales pasaron si no se ejecutaron tras la última edición.
- No borrar pruebas existentes para ocultar fallos.

## 12. Cómo actualizar la documentación del proyecto
- Registrar comandos exactos, conteo de tests pasados/fallidos y resultados en `docs/continuity/SESSION_LOG.md`.
- Actualizar `T-14`, `T-15`, `T-16` en `docs/project/TASKS.md`.
