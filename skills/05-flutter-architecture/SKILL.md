# Skill 05: Arquitectura Flutter

## 1. Objetivo
Establecer y preservar la estructura modular por capas de `geo_explore` (`models/`, `services/`, `providers/`, `screens/`, `widgets/`), la inyección de `MultiProvider` y el cumplimiento estricto de R8 (`< 250` líneas por pantalla).

## 2. Responsabilidades
- Inicializar la estructura Flutter limpia sobre `geo_explore` sin perder su historial Git (`flutter create . --project-name geo_explore --overwrite`).
- Definir fronteras entre capas (UI no hace HTTP directo; modelos no dependen de Flutter UI; persistencia aislada en provider/servicio).
- Vigilar la modularidad de pantallas (`< 250` líneas) y evitar antipatrones como `FutureBuilder` recreado en `build()`.

## 3. Cuándo utilizarlo
- Al inicializar el proyecto Flutter en `geo_explore` (Paso 1).
- Al introducir nuevas carpetas, pantallas, providers o extraer subcomponentes cuando una pantalla se acerque a las 200 líneas.
- Al revisar dependencias en `pubspec.yaml`.

## 4. Contexto y archivos que debe consultar
- [`docs/project/ARCHITECTURE.md`](../../docs/project/ARCHITECTURE.md)
- [`docs/project/DECISIONS.md`](../../docs/project/DECISIONS.md)
- [`docs/project/QUALITY_STANDARDS.md`](../../docs/project/QUALITY_STANDARDS.md)
- [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md) (Pasos 1, 2 y 13)

## 5. Procedimiento operativo
1. Verificar que `geo_explore` tiene `.git` intacto y rama `main` limpia antes de ejecutar `flutter create`.
2. Confirmar presencia de carpetas obligatorias R8: `lib/models/`, `lib/services/`, `lib/screens/`, `lib/widgets/` y `lib/providers/`.
3. Confirmar `pubspec.yaml` con únicamente las dependencias aprobadas (`http`, `provider`, `shared_preferences`, más `flutter_lints` en dev).
4. Verificar que `main.dart` configura `MultiProvider` arriba de `MaterialApp` e inicia `FavoritesProvider()..loadFavorites()`.
5. Auditar que ninguna clase de `lib/screens/` supere las 200–249 líneas; si alguna crece, extraer widgets a `lib/widgets/` (ej. `empty_view.dart` o `_InfoRow`).

## 6. Herramientas y comandos permitidos
- `flutter create . --project-name geo_explore --overwrite` (solo en Paso 1 cuando `pubspec.yaml` está vacío/sin inicializar).
- `flutter pub get`, `flutter analyze`, `wc -l lib/screens/*.dart`.

## 7. Archivos que puede modificar
- `docs/project/ARCHITECTURE.md`, `docs/project/DECISIONS.md`.
- En `geo_explore`: `pubspec.yaml`, `analysis_options.yaml`, `lib/main.dart`, estructura de directorios en `lib/`.

## 8. Entregables
- Esqueleto Flutter válido y modularizado con todas las carpetas R8 y `MultiProvider` configurado.

## 9. Criterios de aceptación
- `flutter analyze` termina con 0 advertencias.
- Todas las carpetas exigidas por R8 existen y contienen responsabilidades bien separadas.
- Ninguna pantalla en `lib/screens/` alcanza 250 líneas.

## 10. Validaciones
- Ejecutar `flutter analyze` y `wc -l lib/screens/*.dart`.
- Revisar `git status` para confirmar que no se generaron archivos basura ni secretos.

## 11. Restricciones
- Prohibido cambiar de arquitectura (ej. introducir Riverpod/BLoC/GetX) sin autorización explícita del estudiante y registro en `DECISIONS.md`.
- Prohibido copiar archivos de `DES_APLIC_MOVIL` (`proceso.md`, `skills/`, etc.) dentro de `geo_explore`.

## 12. Cómo actualizar la documentación del proyecto
- Registrar cualquier ajuste estructural o ADR nuevo en `docs/project/ARCHITECTURE.md` y `docs/project/DECISIONS.md`.
- Actualizar `TASKS.md` y `SESSION_LOG.md`.
