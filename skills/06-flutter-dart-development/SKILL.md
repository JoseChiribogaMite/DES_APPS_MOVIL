# Skill 06: Desarrollo Flutter y Dart

## 1. Objetivo
Implementar las pantallas (`ExplorerScreen`, `CountryDetailScreen`, `FavoritesScreen`) y widgets reutilizables (`LoadingView`, `ErrorView`, `CountryCard`, `SearchForm`) en Dart idiomático con Sound Null Safety estricto, cumpliendo R1, R4, R5, R7 y R8.

## 2. Responsabilidades
- Escribir código Dart/Flutter limpio, legible y comprensible para defensa oral del estudiante.
- Implementar navegación con `Navigator.push` transfiriendo el objeto `Country` (R1).
- Implementar listas dinámicas `ListView.builder` (R4), estados de carga/error/vacío/reintento (R5) y formulario `SearchForm` con `>= 2` validaciones (R7).
- Cumplir ciclo de vida correcto en `StatefulWidget` (`initState`, `dispose`, comprobación `mounted`).

## 3. Cuándo utilizarlo
- Al implementar Pasos 6, 7, 8, 9, 10 (pantallas/widgets) u 11 de `proceso.md`.
- Al desarrollar una mejora funcional en una rama `feature/<usuario>-<mejora>` para un compañero.

## 4. Contexto y archivos que debe consultar
- [`docs/project/REQUIREMENTS.md`](../../docs/project/REQUIREMENTS.md)
- [`docs/project/QUALITY_STANDARDS.md`](../../docs/project/QUALITY_STANDARDS.md)
- [`docs/project/ARCHITECTURE.md`](../../docs/project/ARCHITECTURE.md)
- [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md) (Pasos 6–11)
- [`UNIDAD_1/Intro Dart/laboratorio_1_variables_null_safety.dart`](../../UNIDAD_1/Intro%20Dart/laboratorio_1_variables_null_safety.dart)

## 5. Procedimiento operativo
1. Revisar los contratos de `Country`, `CountryService` y `FavoritesProvider` antes de construir la UI.
2. Crear widgets reutilizables (`LoadingView`, `ErrorView`, `CountryCard`, `SearchForm`) con constructores `const` cuando corresponda.
3. En `SearchForm`: configurar `GlobalKey<FormState>`, `TextEditingController` (con `dispose()`), `TextInputAction.search` y las 3 reglas de validación (no vacío, `>= 2` caracteres, solo letras/espacios/guiones/apóstrofos).
4. En `ExplorerScreen`: manejar `_countries`, `_isLoading`, `_errorMessage`, `_activeQuery` desde `initState()`, verificando `if (!mounted) return;` antes de `setState()`.
5. Conectar `Navigator.push(context, MaterialPageRoute(builder: (_) => CountryDetailScreen(country: country)))` y `FavoritesScreen`.
6. Verificar `wc -l lib/screens/*.dart` (`< 250`) y `flutter analyze`.

## 6. Herramientas y comandos permitidos
- `flutter analyze`, `flutter test`, `flutter run`, `wc -l lib/screens/*.dart`.
- Git local (`git status`, `git diff`, commits Conventional Commits solo cuando el usuario lo autorice).

## 7. Archivos que puede modificar
- En `geo_explore`: `lib/main.dart`, `lib/screens/*.dart`, `lib/widgets/*.dart`.
- En repositorios de compañeros (Fase 3): únicamente archivos en rama `feature/<user>-<mejora>` o `fix/<user>-<mejora>`.

## 8. Entregables
- Pantallas y widgets funcionales compilando sin errores ni advertencias de analizador.

## 9. Criterios de aceptación
- `ExplorerScreen`, `CountryDetailScreen` y `FavoritesScreen` navegan correctamente pasando datos reales (R1).
- `ListView.builder` renderiza `CountryCard` dinámicamente sin overflows (R4).
- `SearchForm` muestra mensajes de validación con texto vacío, 1 carácter y caracteres inválidos (R7).
- Ninguna pantalla alcanza 250 líneas (R8) y `flutter analyze` reporta 0 issues.

## 10. Validaciones
- `flutter analyze` == 0 issues.
- `wc -l lib/screens/*.dart` < 250 para cada archivo.
- `flutter test` aprobado tras cambios.

## 11. Restricciones
- Prohibido usar operador `!` sin comprobación explícita de nulabilidad.
- Prohibido crear el `Future` de carga dentro del método `build()`.
- Prohibido publicar (`git push`) o iniciar código sin autorización en la fase actual.

## 12. Cómo actualizar la documentación del proyecto
- Actualizar estado de tareas `T-09`..`T-13` en `docs/project/TASKS.md` solo con evidencia real.
- Registrar archivos modificados, comandos y resultados en `docs/continuity/SESSION_LOG.md`.
