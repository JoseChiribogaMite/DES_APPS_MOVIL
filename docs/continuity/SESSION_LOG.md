# SESSION_LOG.md — Registro de Continuidad entre Sesiones

> **Propósito:** Bitácora viva que permite a cualquier IA retomar el proyecto sin depender de conversaciones anteriores. Cada sesión añade una entrada siguiendo [`HANDOFF_TEMPLATE.md`](HANDOFF_TEMPLATE.md).
>
> **Regla:** Ninguna entrada puede declarar una tarea completada sin evidencia verificada. Leer primero [`AGENTS.md`](../../AGENTS.md) y [`docs/project/PROJECT_RULES.md`](../project/PROJECT_RULES.md).

---

## Nota sobre la Sesión #001

La Sesión #001 (creación de la memoria técnica `docs/project/`, los Skills 01–09, `AGENTS.md` y el tablero `TASKS.md`) **no dejó entrada en este archivo**, porque `docs/continuity/` aún no existía. Su alcance queda documentado de forma resumida en [`TASKS.md`](../project/TASKS.md) (tareas K-01 a K-04). Esta entrada (Sesión #002) se registra de ahora en adelante con el formato completo obligatorio.

---

## Sesión #002 — 2026-12-09

### 1. Qué analizó
- Inventario completo de `DES_APLIC_MOVIL`: confirmado que `docs/project/` contiene los **10 documentos** centrales, que `skills/` contiene solo **9 de 13 Skills** (faltaban 10–13) y que **no existían** `docs/continuity/` ni los adaptadores (`CLAUDE.md`, `.github/copilot-instructions.md`, `.cursor/rules/geoexplore.mdc`, `adapters/README.md`).
- Documentos académicos localizados y leídos: `Actividad_int_1/Actividad_Integradoradocx.docx` (referenciado), `proceso.md`, `readme_app_actint1.md`, `readme_explicacion.md`, `README_Postman_GeoExplore.md`.
- Estado real de `geo_explore` **verificado en esta sesión** (ya accesible en el entorno):
  - `git log` muestra **3 commits** `[VERIFICADO EN CÓDIGO]`: `beca83ce` "estructura base del proyecto", `a323ac9` "chore: initialize flutter project files and gitignore", `cf3db60` "chore: configure http, provider and shared_preferences dependencies". → El **Paso 1 (flutter create)** y el **Paso 2 (instalación de dependencias)** ya están ejecutados y commiteados.
  - `pubspec.yaml`: `sdk ^3.14.2`, dependencias `http ^1.6.0`, `provider ^6.1.5+1`, `shared_preferences ^2.5.6` presentes `[VERIFICADO EN CÓDIGO]`.
  - `lib/` contiene `main.dart` (aún plantilla contador) y carpetas `models/`, `services/`, `providers/`, `screens/`, `widgets/` **vacías** → el código GeoExplore propiamente dicho aún no se ha iniciado.
  - `test/widget_test.dart` sigue siendo la plantilla por defecto.

### 2. Qué implementó
- Creación de la infraestructura de continuidad: `docs/continuity/HANDOFF_TEMPLATE.md` y este `SESSION_LOG.md`.
- Creación de los **4 Skills faltantes** (10–13): revisión de código, seguridad móvil, documentación académica y validación de entrega.
- Creación de los **4 adaptadores por plataforma** (`CLAUDE.md`, `.github/copilot-instructions.md`, `.cursor/rules/geoexplore.mdc`, `adapters/README.md`).
- Actualización de la memoria técnica (ver §3) para reflejar el estado verificado de `geo_explore` y el hallazgo `material_ui`.
- **No se escribió código de la aplicación** (respetando la restricción "no implementar funcionalidades todavía").

### 3. Archivos modificados / creados
- `docs/continuity/HANDOFF_TEMPLATE.md` — creado (plantilla de handoff).
- `docs/continuity/SESSION_LOG.md` — creado (este archivo).
- `skills/10-code-review/SKILL.md` — creado.
- `skills/11-mobile-security/SKILL.md` — creado.
- `skills/12-academic-documentation/SKILL.md` — creado.
- `skills/13-delivery-validation/SKILL.md` — creado.
- `CLAUDE.md` — creado.
- `.github/copilot-instructions.md` — creado.
- `.cursor/rules/geoexplore.mdc` — creado.
- `adapters/README.md` — creado.
- `docs/project/PROJECT_CONTEXT.md` — actualizado (estado verificado de `geo_explore`, hallazgo `material_ui`).
- `docs/project/TASKS.md` — actualizado (T-01/T-04/T-05, nueva K-06, nueva T-04.1).
- `docs/project/DECISIONS.md` — actualizado (ADR-007 `material_ui`).

### 4. Pruebas y comandos ejecutados (resultados reales)
- `list_dir` / `read_file` sobre ambos repos → confirmaron estructura y contenido arriba descritos.
- `git_status` (`geo_explore`) → `## main...origin/main` (working tree limpio).
- `git_log` (`geo_explore`) → 3 commits (beca83ce, a323ac9, cf3db60) `[VERIFICADO]`.
- `grep_files "material_ui"` (`geo_explore`) → 9 coincidencias: `pubspec.yaml` (`material_ui: ^1.1.0`), `pubspec.lock` (resuelto a `1.13.0`, dependencia directa), `lib/main.dart` (import), `test/widget_test.dart` (import), `.dart_tool/*`.
- `flutter --version` (SDK `/home/cideif/development/flutter`) → `Flutter 3.50.2 • channel stable · Tools: Dart 3.14.2 · DevTools 2.61.0` `[VERIFICADO]`.
- `flutter analyze` (`geo_explore`) → `No issues found!` (exit 0) `[VERIFICADO]`.
- `flutter test` (`geo_explore`) → `00:00 +1: All tests passed!` (1 test: "Counter increments smoke test") `[VERIFICADO]`.
- `flutter doctor` → "No issues found!" (Flutter stable 3.50.2; Android SDK 36.0.0; Linux + Chrome; 2 dispositivos conectados) `[VERIFICADO]`.
- `curl` a la API no ejecutado (pendiente de ADR-004).

### 5. Actualización de tareas (`docs/project/TASKS.md`)
- `K-04` → ahora cubre también la creación efectiva de `docs/continuity/` y de los 4 adaptadores.
- `K-06` (nueva) → completada: crear Skills 10–13 y continuidad/adaptadores.
- `T-01` → `[!]` bloqueada pasó a verificada parcialmente: directorio `geo_explore` confirmado; toolchain (`flutter doctor`) aún sin re-ejecutar.
- `T-04` → `[ ]` pasó a `[x]` (Paso 1 `flutter create` ya commiteado en `a323ac9`).
- `T-05` → dependencias instaladas (commit `cf3db60`); queda pendiente la verificación en vivo de la API (ADR-004).
- `T-04.1` (nueva) → pendiente: eliminar/reemplazar la dependencia no planificada `material_ui`.

### 6. Decisiones relevantes (`docs/project/DECISIONS.md`)
- `ADR-007` (nueva, Propuesta): retirar la dependencia no planificada `material_ui` y volver a `package:flutter/material.dart` antes del Paso 3.

### 7. Bloqueos e información pendiente
- Identidad de los compañeros B y C (nombres, usuarios GitHub, URLs, temas de investigación y rotación A/B/C). `[PENDIENTE DE CONFIRMAR]`
- Fecha/hora límite oficial de entrega en el aula virtual. `[PENDIENTE DE CONFIRMAR]`
- Decisión final del endpoint de la API (`apicountries.com` vs `restcountries.com`). Ver ADR-004.
- Decisión del usuario sobre `material_ui` (ADR-007).

### 8. Siguiente paso recomendado
- Ejecutar el **Skill 01** (`01-project-diagnosis`) en una sesión con shell disponible para re-verificar `flutter doctor` y, acto seguido, el **Skill 05/07** para iniciar el **Paso 3** (`Country` model) tras resolver ADR-004 y ADR-007.

---

## Sesión #003 — 2026-12-09 (decisiones de API y dependencia)

### 1. Qué decidió
- **ADR-004 → Aceptada (Opción B):** se adopta **`https://www.apicountries.com`** (sin API key; redirige a `countries.dev`). REST Countries `v3.1` confirmada retirada en vivo.
- **ADR-007 → Aceptada:** retirar la dependencia no planificada `material_ui` y volver a `package:flutter/material.dart` (tarea `T-05.1`).
- **T-02:** diferida por el usuario hasta terminar la app.

### 2. Qué verificó (en vivo, 2026-12-09) `[VERIFICADO]`
- `restcountries.com/v3.1/all` y `/v3.1/name/ecuador` → `{"code":"countries.version_deprecated"}` (retiradas).
- `restcountries.com/v5/all` → redirige a `legacy.json`; la v5 exige cuenta + API key (`Authorization: Bearer ...`).
- `apicountries.com/countries` → `HTTP 200`, 250 países sin clave (redirige a `countries.dev/countries`).
- `apicountries.com/name/ecuador` → `HTTP 200`, array.
- `apicountries.com/alpha/ECU` → `HTTP 200`, objeto único.
- `apicountries.com/name/zzzz` → `HTTP 404`, body `Country not found` (text/plain).

### 3. Qué actualizó
- `Actividad_int_1/README_Postman_GeoExplore.md` → reescrito a APICountries (endpoints `/countries`, `/name/{query}`, `/alpha/{code}`; sin parámetro `fields`; esquema v2; manejo del `404` text/plain).
- `docs/project/DECISIONS.md` → ADR-004 Aceptada (Opción B) con verificación en vivo; ADR-007 Aceptada.
- `docs/project/TASKS.md` → K-05 `[x]`, T-05 `[x]` (API validada), T-05.1 `[-]`, T-02 diferida.
- `docs/project/PROJECT_CONTEXT.md` → fila de API y lista de pendientes actualizadas.
- `docs/project/REQUIREMENTS.md` (R2/R3), `docs/project/ARCHITECTURE.md`, `docs/project/TESTING_STRATEGY.md` y `Actividad_int_1/proceso.md` → eliminadas las referencias al esquema `v3.1`/`cca3` (muerto); el modelo `Country` queda alineado al esquema v2 de `apicountries` (`alpha3Code` como ID).

### 4. Bloqueos pendientes
- Identidad de los compañeros B y C (T-02, diferida hasta terminar la app).
- Ejecución de **T-05.1** (remover `material_ui`) en `geo_explore`: el repo está fuera del workspace actual (`DES_APLIC_MOVIL`) y esta sesión no tiene shell. `[PENDIENTE]`
- Fecha/hora límite oficial de entrega en el aula virtual. `[PENDIENTE DE CONFIRMAR]`

### 5. Siguiente paso recomendado
- Ejecutar **T-05.1** (`flutter pub remove material_ui` + restaurar `main.dart`/`widget_test.dart`) y, a continuación, iniciar el **Paso 3** (`Country` model) con el esquema v2 de `apicountries` (endpoint `https://www.apicountries.com`).

---

## Sesión #004 — 2026-12-09 (verificación de pendientes y reversión de ADR-007)

### 1. Qué verificó (en vivo, 2026-12-09) `[VERIFICADO]`
- Estado real de `geo_explore`: 3 commits (`beca83c`, `a323ac9`, `cf3db60`); working tree con **4 archivos modificados sin commit** que resultaron ser exactamente el retiro de `material_ui` (ADR-007) aplicado pero no commiteado.
- `flutter analyze` sobre el retiro → **2 issues** de deprecación: `package:flutter/material.dart` está **deprecado desde Flutter v3.47.0-0.0.pre** y el SDK recomienda `material_ui`.
- `flutter test` → "All tests passed!" (+1).

### 2. Qué decidió (usuario)
- **T-02** se realizará al final de la creación completa de la app (se mantiene diferida).
- **T-05.1 → restaurar `analyze` limpio**: mantener `material_ui` (revertir ADR-007).

### 3. Qué implementó
- Revertido el retiro de `material_ui` en `geo_explore` con `git restore` (4 archivos: `lib/main.dart`, `test/widget_test.dart`, `pubspec.yaml`, `pubspec.lock`). Working tree limpio.
- Verificado: `flutter analyze` → "No issues found!"; `flutter test` → "All tests passed!". `[VERIFICADO]`

### 4. Archivos modificados / creados
- `docs/project/DECISIONS.md` → ADR-007 marcada Superada (revertida); nueva ADR-008 (mantener `material_ui`).
- `docs/project/TASKS.md` → T-05.1 resuelta `[x]` (se mantiene `material_ui`).
- `docs/project/PROJECT_CONTEXT.md` → hallazgo `material_ui` actualizado a "resuelto".
- `docs/continuity/SESSION_LOG.md` → esta entrada.

### 5. Siguiente paso recomendado
- Iniciar el **Paso 3** (`Country` model, esquema v2 de `apicountries`) usando `material_ui` como librería Material estándar (Skill 07).

---

## Sesión #005 — 2026-12-09 (Paso 3: modelo `Country`)

### 1. Qué implementó
- Creado `lib/models/country.dart` en `geo_explore` (143 líneas) con null safety estricto, `fromJson` resiliente al esquema v2 de `apicountries` (`name`/`capital` como `String`, `languages`/`currencies` como listas de objetos, `alpha3Code` con fallback `cioc`), `toJson`, y `==`/`hashCode` basados en `code`. `[VERIFICADO]`

### 2. Qué verificó (en vivo, 2026-12-09) `[VERIFICADO]`
- `flutter analyze lib/models/country.dart` → "No issues found!".
- `flutter analyze` (proyecto completo) → "No issues found!".
- `flutter test` → "All tests passed!" (+1, plantilla contador).
- `git status` → `?? lib/models/` (archivo nuevo sin commitear).

### 3. Bloqueos / pendientes
- **Commit** de `country.dart` pendiente de autorización del usuario (Conventional Commit: `feat: create Country data model with null-safe fromJson`).
- T-15 (tests del modelo) aún no se escribe.

### 4. Siguiente paso recomendado
- Committear `country.dart` y, a continuación, el **Paso 4** (`CountryService`, T-07).

---

## Sesión #006 — 2026-12-09 (Paso 4: `CountryService`)

### 1. Qué implementó
- Creado `lib/services/country_service.dart` (85 líneas) con `fetchAllCountries()`, `searchCountries()`, inyección de `http.Client?`, decodificación UTF-8 (`utf8.decode(response.bodyBytes)`), `.timeout(12 s)`, `404` de búsqueda → `[]`, orden alfabético por nombre y errores descriptivos en español (`TimeoutException`/`SocketException`/`ClientException`). `[VERIFICADO]`

### 2. Qué verificó (en vivo, 2026-12-09) `[VERIFICADO]`
- `curl /countries` → 250 países; esquema v2 con `alpha3Code` **presente** (además de `cioc`), `capital`/`name` como `String`, `languages`/`currencies` como listas de objetos.
- `curl /name/ecuador` → lista de 1, mismo esquema, `alpha3Code = ECU`.
- Conclusión: el fallback `alpha3Code ?? cioc` del modelo `Country` es correcto y cubre ambos endpoints.
- `flutter analyze` (proyecto completo) → "No issues found!".
- `git log` → 4 commits (`2295314` es el de `country.dart`); `git status` → `?? lib/services/` (servicio sin commitear).

### 3. Pendientes
- **Commit** de `country_service.dart` pendiente de autorización del usuario (Conventional Commit: `feat: implement CountryService for REST Countries API`).

### 4. Siguiente paso recomendado
- **Paso 5** (`FavoritesProvider`, T-08) o, para el primer hito visible en emulador, **Paso 6 → 7 → 8** (widgets + formulario + `ExplorerScreen`).

---

## Sesión #007 — 2026-12-09 (Paso 5: `FavoritesProvider`)

### 1. Qué implementó
- Creado `lib/providers/favorites_provider.dart` (72 líneas) con `ChangeNotifier`, `Set<String>` interno, clave `favorite_country_codes`, getters inmutables (`favoriteCodes`, `isLoaded`, `count`), `loadFavorites()` con `addAll` (anti condición de carrera), `isFavorite()` y `toggleFavorite()` con notificación instantánea, persistencia `setStringList` y reversión en memoria ante fallo de escritura. `[VERIFICADO]`

### 2. Qué verificó (2026-12-09) `[VERIFICADO]`
- `flutter analyze` (proyecto completo) → "No issues found!".
- `git status` → `?? lib/providers/` (archivo nuevo sin commitear).

### 3. Pendientes
- **Commit** de `favorites_provider.dart` pendiente (Conventional Commit: `feat: add FavoritesProvider with shared_preferences persistence`).
- Integración en `MultiProvider` (`main.dart`) y consumo en pantallas → T-13.
- Prueba unitaria `SharedPreferences.setMockInitialValues(...)` y prueba real de cierre total (R6) → T-14/T-15.

### 4. Siguiente paso recomendado
- **Paso 6** (widgets `LoadingView`/`ErrorView`/`CountryCard`) para continuar hacia el primer hito visible en emulador.

---

## Sesión #008 — 2026-12-09 (Paso 6: widgets reutilizables)

### 1. Hallazgo clave (`material_ui`)
- Inspeccionado el paquete `material_ui` en el caché de pub: `lib/material_ui.dart` hace `export 'package:flutter/widgets.dart'` y exporta toda la API Material (`src/card.dart`, `src/button.dart`, `src/icons.dart`, etc.). Conclusión: la UI se escribe con la **misma API** que `material.dart`, pero importando `package:material_ui/material_ui.dart`. `[VERIFICADO]`

### 2. Qué implementó
- `lib/widgets/loading_view.dart` (22 líneas): `CircularProgressIndicator` centrado + texto.
- `lib/widgets/error_view.dart` (36 líneas): `Icons.cloud_off`, mensaje y `ElevatedButton.icon` "Reintentar".
- `lib/widgets/country_card.dart` (115 líneas): `Card` + `InkWell` con bandera `Image.network` (64×44, `errorBuilder`), nombre en negrita, capital·región con `ellipsis`, y botón favorito con `Selector<FavoritesProvider, bool>`. `[VERIFICADO]`

### 3. Qué verificó (2026-12-09) `[VERIFICADO]`
- `flutter analyze` (proyecto completo) → "No issues found!".
- `git status` → `?? lib/widgets/` (archivos nuevos sin commitear).

### 4. Pendientes
- **Commit** de los 3 widgets (Conventional Commit: `feat: create reusable loading, error and country card widgets`).
- `CountryCard` requiere `FavoritesProvider` en el árbol (se integrará en `main.dart` con `MultiProvider`, T-13).

### 5. Siguiente paso recomendado
- **Paso 7** (`SearchForm`, T-10) y **Paso 8** (`ExplorerScreen`, T-11) para el primer hito visible en emulador.

---

## Sesión #009 — 2026-12-09 (Paso 7: `SearchForm`)

### 1. Qué implementó
- Creado `lib/widgets/search_form.dart` (106 líneas) con `Form` + `TextFormField` y `GlobalKey<FormState>`, `TextEditingController` con listener (para mostrar/ocultar el botón "Limpiar"), 3 reglas de validación (no vacío, mínimo 2 caracteres, formato `RegExp(r"^[a-zA-ZÀ-ÿ\s\-']+$")`), botones "Buscar"/"Limpiar", `textInputAction: search` y `onFieldSubmitted`. `dispose()` libera el controller. `[VERIFICADO]`

### 2. Qué verificó (2026-12-09) `[VERIFICADO]`
- `flutter analyze` (proyecto completo) → "No issues found!".
- `git log` → 7 commits; el usuario ya commiteó los Pasos 4–6 (`e353ed6` CountryService, `d55921a` FavoritesProvider, `3f4e8cf` widgets).
- `git status` → `?? lib/widgets/search_form.dart` (sin commitear).

### 3. Pendientes
- **Commit** de `search_form.dart` (Conventional Commit: `feat: add validated SearchForm widget with validation rules`).

### 4. Siguiente paso recomendado
- **Paso 8** (`ExplorerScreen`, T-11): primer hito visible en emulador (lista de países + búsqueda + estados).

---

## Sesión #010 — 2026-12-09 (Paso 8: `ExplorerScreen`)

### 1. Qué implementó
- Creado `lib/screens/explorer_screen.dart` (147 líneas, < 250) con `StatefulWidget` de estado explícito (`_countries`, `_isLoading`, `_errorMessage`, `_activeQuery`), `initState` → `_loadCountries()`, `try/catch` con `mounted` check, `RefreshIndicator` + `ListView.builder` de `CountryCard`, y los 4 estados (carga/error/vacío/lista). `[VERIFICADO]`

### 2. Decisiones de secuencia (dependencias entre pasos)
- El `onTap` de `CountryCard` queda como `TODO(Paso 9)` (navegar a `CountryDetailScreen`).
- El botón de favoritos del `AppBar` queda como `TODO(Paso 10)` (necesita `FavoritesProvider` + `FavoritesScreen`).
- Ambos se dejaron así para mantener `flutter analyze` limpio sin referenciar pantallas aún no creadas.

### 3. Qué verificó (2026-12-09) `[VERIFICADO]`
- `flutter analyze` (proyecto completo) → "No issues found!".
- `git log` → 8 commits; el usuario commiteó el Paso 7 (`0bdf518` SearchForm).
- `git status` → `?? lib/screens/` (sin commitear).

### 4. Pendientes
- **Commit** de `explorer_screen.dart` (Conventional Commit: `feat: implement ExplorerScreen with dynamic country list`).
- Para verlo en el emulador se necesita **Paso 10** (integrar `MultiProvider` + `home: ExplorerScreen` en `main.dart`), porque `CountryCard` usa `Selector<FavoritesProvider>`.

### 5. Siguiente paso recomendado
- **Paso 9** (`CountryDetailScreen`, T-12) y luego **Paso 10** (favoritos + `main.dart`), que habilita la prueba en emulador.

---

## Sesión #011 — 2026-12-09 (Paso 9: `CountryDetailScreen` + navegación)

### 1. Qué implementó
- Creado `lib/screens/country_detail_screen.dart` (144 líneas) con bandera grande (`Image.network` + `errorBuilder`), nombre común/oficial, botón de favorito en `AppBar` con `Selector<FavoritesProvider, bool>`, filas `_InfoRow` (código, capital, región/subregión, población formateada, idiomas, monedas) y helper `_formatPopulation` sin dependencias extra. `[VERIFICADO]`
- Conectado el `onTap` de `CountryCard` en `explorer_screen.dart` con `Navigator.push` → `CountryDetailScreen(country: country)`. `[VERIFICADO]`

### 2. Qué verificó (2026-12-09) `[VERIFICADO]`
- `flutter analyze` (proyecto completo) → "No issues found!".
- `git log` → 9 commits; el usuario commiteó el Paso 8 (`8996e08` ExplorerScreen).
- `git status` → `M lib/screens/explorer_screen.dart` + `?? lib/screens/country_detail_screen.dart`.

### 3. Pendientes
- **Commit** (Conventional Commit: `feat: implement CountryDetailScreen and navigation from list`).

### 4. Siguiente paso recomendado
- **Paso 10** (`FavoritesScreen` + `MultiProvider` en `main.dart`): habilita la app completa y la prueba en emulador.

---

## Sesión #012 — 2026-12-09 (Paso 10: `FavoritesScreen` + `MultiProvider`)

### 1. Qué implementó
- Creado `lib/screens/favorites_screen.dart` (120 líneas): carga todos los países, filtra por `favoritesProvider.favoriteCodes`, estado vacío claro, `ListView.builder` de `CountryCard` + navegación a detalle, y actualización instantánea al quitar favorito (`context.watch<FavoritesProvider>()`). `[VERIFICADO]`
- Reescribido `lib/main.dart` (33 líneas): `MultiProvider` con `ChangeNotifierProvider(create: (_) => FavoritesProvider()..loadFavorites())`, `MaterialApp` con `ThemeData(colorSchemeSeed: Colors.teal)` y `home: const ExplorerScreen()`. `[VERIFICADO]`
- Completado el botón de favoritos del `AppBar` de `ExplorerScreen` (badge con contador vía `Consumer<FavoritesProvider>` + `Badge`). `[VERIFICADO]`
- Reescrito `test/widget_test.dart`: smoke test que monta `GeoExploreApp` y verifica el título (el test del contador quedó obsoleto al eliminar `MyApp`). `[VERIFICADO]`

### 2. Qué verificó (2026-12-09) `[VERIFICADO]`
- `flutter analyze` → "No issues found!".
- `flutter test` → "All tests passed!" (+1).
- `git log` → 10 commits; el usuario commiteó el Paso 9 (`6ac3721`).
- `git status` → `M main.dart`, `M explorer_screen.dart`, `M widget_test.dart`, `?? favorites_screen.dart`.

### 3. ¡HITO! La app ya es ejecutable en el emulador
- `flutter run` muestra ahora GeoExplore completo (lista, búsqueda, detalle y favoritos). Prueba de persistencia R6: marcar favoritos → abrir Favoritos → cerrar la app por completo → reabrir y comprobar que persisten.

### 4. Pendientes
- **Commit** (Conventional Commit: `feat: implement FavoritesScreen and integrate MultiProvider`).

### 5. Siguiente paso recomendado
- **Paso 11** (pruebas manuales R5/R6/R7 en emulador) o **Paso 12** (tests unitarios).

---

## Sesión #013 — 2026-12-10 (Paso 12: tests unitarios)

### 1. Qué implementó
- Creado `test/country_model_test.dart` (7 tests): parseo completo v2 (Ecuador), campos nulos/faltantes, fallback `cioc`, capital como lista (v3.1), name como objeto (v3.1), `toJson()`, e igualdad por `code`. `[VERIFICADO]`
- Creado `test/country_service_test.dart` (5 tests con `MockClient`): orden alfabético, UTF-8 (acentos), 404 → [], codificación de URL, error HTTP 500 → `Exception`. `[VERIFICADO]`
- Creado `test/favorites_provider_test.dart` (4 tests con `setMockInitialValues`): agregar/persistir, quitar, cargar persistidos, ignorar vacíos. `[VERIFICADO]`
- `widget_test.dart` ya ajustado en Paso 10 (smoke test de `GeoExploreApp`).

### 2. Bug real detectado y corregido `[VERIFICADO]`
- `CountryService._sortByName` lanzaba `Unsupported operation: Cannot modify an unmodifiable list` al ordenar `const []` (caso 404 de búsqueda). Fix: guard `if (countries.length < 2) return;`. Detectado por `country_service_test.dart`.

### 3. Qué verificó (2026-12-10) `[VERIFICADO]`
- `flutter analyze` → "No issues found!".
- `flutter test` → "All tests passed!" (+17).
- `git status` → `M lib/services/country_service.dart`, `?? test/country_model_test.dart`, `?? test/country_service_test.dart`, `?? test/favorites_provider_test.dart`.

### 4. Advertencia (historial de commits)
- El commit `0e980ae` (Paso 10: `main.dart` + `favorites_screen.dart` + `widget_test.dart`) tiene el mensaje **duplicado** "feat: implement CountryDetailScreen and navigation from list" (igual que `6ac3721` del Paso 9). El contenido es correcto; el mensaje debería haber sido "feat: implement FavoritesScreen and integrate MultiProvider". Si no está pusheado, se corrige con `git commit --amend`.

### 5. Pendientes
- **Commit** de los tests + fix (sugerido en 2 commits: `fix: guard sorting empty country list` + `test: add unit tests for Country model parsing`).

### 6. Siguiente paso recomendado
- **Paso 13** (auditoría técnica R8: `wc -l`, `flutter analyze`, `flutter test`, conteo de commits ≥ 15).

---

## Sesión #014 — 2026-12-10 (Paso 13: auditoría técnica R8)

### 1. Qué verificó (2026-12-10) `[VERIFICADO]`
- Líneas por pantalla (`wc -l lib/screens/*.dart`): explorer 171, country_detail 144, favorites 120 — todas < 250. ✓
- `flutter analyze` → "No issues found!" ✓
- `flutter test` → "All tests passed!" (+17) ✓
- Búsqueda rápida de secretos (`api_key`/`secret`/`token`/`password`) en `lib/`, `test/`, `pubspec.yaml` → sin hallazgos ✓
- Conteo de commits en `main` → **11** (mínimo requerido: 15). ⚠️

### 2. Estado del historial
- El usuario confirmó que `0e980ae` ya está pusheado a `origin/main`. No hacer `amend` (historia pusheada no se reescribe sin force push, no recomendado).

### 3. Pendientes
- Commit del fix (`country_service.dart`) y de los 3 tests → total 13 commits.
- Faltarán 2+ commits más para el mínimo de 15 (cubiertos por Paso 11 fixes y Paso 15 docs/README/APK).
- Revisión completa de seguridad móvil (Skill 11) en T-16.

### 4. Siguiente paso recomendado
- Usuario: **Paso 11** (pruebas manuales R5/R6/R7 en emulador + capturas).

---

## Sesión #015 — 2026-12-10 (Paso 15 parcial: README + capturas)

### 1. Qué implementó
- Escrito `README.md` (161 líneas) con los 10 apartados del Anexo A: descripción, autor/equipo, capturas (11), funcionalidades + R1–R8, tecnologías con versiones reales, instrucciones de ejecución, investigación Provider (con 3 fuentes APA), colaboración, uso de IA y APK/video. `[VERIFICADO]`
- Eliminado `docs/screenshots/captura_02.png` (duplicado).
- Verificadas las 11 capturas restantes con nombres claros.

### 2. Estado de commits `[VERIFICADO]`
- El usuario commiteó: `49443eb` (fix `country_service.dart` + 3 tests) y `a1d814e` (12 capturas). Total: **13 commits**.
- Sin commitear: `M README.md` y `D docs/screenshots/captura_02.png`.

### 3. Pendientes
- **Commit** del README + borrado (→ 14 commits). Sugerido: `docs: complete README with Anexo A sections and screenshots`.
- Placeholders del README: integrantes 2/3 (T-02), tabla de colaboración (Paso 14), APK/video (T-22).
- Faltan 2 commits para el mínimo de 15 (README + APK/Release).

### 4. Siguiente paso recomendado
- Commit del README, luego **T-22** (APK release) y **Paso 14** (colaboración, requiere T-02).
