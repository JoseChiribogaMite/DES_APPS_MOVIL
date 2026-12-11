# DECISIONS.md — Registro de Decisiones Técnicas (ADR)

Registro histórico de decisiones arquitectónicas y técnicas de **GeoExplore**, diferenciando decisiones existentes en los documentos base de propuestas nuevas introducidas para reforzar calidad y portabilidad.

---

## ADR-001: Selección de `Provider` como técnica de investigación aplicada
- **Estado:** Aceptada `[DECISIÓN EXISTENTE / proceso.md]`
- **Contexto:** La actividad exige investigar e implementar una técnica no vista en clase (no repetible entre los 3 integrantes del equipo).
- **Decisión:** Implementar `FavoritesProvider` (`ChangeNotifier`) con `MultiProvider` en `main.dart` para compartir el estado de favoritos entre `ExplorerScreen`, `CountryDetailScreen` y `FavoritesScreen`.
- **Justificación:** Resuelve sincronización entre 3 pantallas sin `setState` en cascada, es oficial y ampliamente documentado en `pub.dev` y `docs.flutter.dev`, y se distingue claramente de `shared_preferences` para defensa oral.
- **Condición pendiente:** Confirmar con compañeros B y C que ninguno haya elegido `Provider` para evitar duplicación de tema en el equipo. `[PENDIENTE DE CONFIRMAR]`

---

## ADR-002: Uso de `package:http` en lugar de `dio`
- **Estado:** Aceptada `[DECISIÓN EXISTENTE / proceso.md]`
- **Contexto:** R2 permite `http` o `dio` para consumo REST asíncrono.
- **Decisión:** Usar `http` (paquete oficial de Dart) con `http.Client?` inyectable opcionalmente en `CountryService`.
- **Justificación:** Para 2 endpoints `GET` simples, `http` evita sobrecarga de dependencias y facilita explicar `async`/`await`, `Future`, códigos HTTP y decodificación UTF-8 en evaluación. La inyección opcional de `http.Client` permite pruebas unitarias sin red (`MockClient`) `[PROPUESTA NUEVA]`.

---

## ADR-003: Persistencia de códigos de país (`alpha3Code`) en `SharedPreferences`
- **Estado:** Aceptada `[DECISIÓN EXISTENTE / proceso.md]`
- **Contexto:** R6 requiere persistir favoritos o preferencias localmente tras cerrar la app.
- **Decisión:** Guardar `List<String>` con códigos ISO de 3 letras bajo la clave `'favorite_country_codes'` en `SharedPreferences`.
- **Consecuencias y riesgo conocido:** Es ligero e ideal para `SharedPreferences`, pero reconstruir los objetos `Country` en `FavoritesScreen` depende de tener la lista de países cargada en memoria. Si el usuario abre `FavoritesScreen` sin conexión inicial, conviene contemplar un estado de error/recarga o una caché JSON ligera opcional.

---

## ADR-004: Endpoint de API de Países (`apicountries.com` vs `restcountries.com`) y desalineación con Postman
- **Estado:** Aceptada `[CONFIRMADA POR EL USUARIO — 2026-12-09, Opción B]`
- **Contexto:**
  - `Actividad_Integradoradocx.docx` y `README_Postman_GeoExplore.md` indicaban `https://restcountries.com/v3.1`.
  - El cambio local sin commit en `Actividad_int_1/proceso.md` reporta (fecha 2026-12-09) que `https://restcountries.com/v3.1/all` devolvió `"countries.version_deprecated"` y que `/v5` exige `Authorization: Bearer YOUR_KEY`, proponiendo usar **`https://www.apicountries.com/countries`** y **`https://www.apicountries.com/name/{query}`** (gratuitos y sin clave).
- **Decisión final (2026-12-09):** se adopta **`https://www.apicountries.com`** (Opción B, sin API key; redirige a `countries.dev`). Endpoints confirmados en vivo: `/countries` (lista, array), `/name/{query}` (búsqueda, array), `/alpha/{code}` (código, objeto único). Sin parámetro `fields`. `Country.fromJson` usa el esquema real de `apicountries` (tipo v2): `name` y `capital` son `String`, `languages`/`currencies` son listas de objetos y `alpha3Code` es el código ID.
- **Verificación en vivo (2026-12-09) `[VERIFICADO]`:**
  - `https://restcountries.com/v3.1/all` → `HTTP 200` pero body `{"code":"countries.version_deprecated"}` (retirada).
  - `https://restcountries.com/v3.1/name/ecuador` → mismo error de deprecación.
  - `https://restcountries.com/v5/all` → redirige a `legacy.json`; la nueva v5 exige cuenta y API key (`Authorization: Bearer ...`).
  - `https://www.apicountries.com/countries` → redirige a `https://countries.dev/countries`, `HTTP 200`, 250 países sin clave (incluye `alpha3Code`, `flags.png`, `capital`, `region`, `subregion`, `population`, `languages`, `currencies`).
  - `https://www.apicountries.com/name/ecuador` → `HTTP 200`, array con Ecuador.
  - `https://www.apicountries.com/alpha/ECU` → `HTTP 200`, objeto único.
  - `https://www.apicountries.com/name/zzzz` → `HTTP 404`, body `Country not found` (text/plain).
- **Acción:**
  1. ~~Elección del usuario~~ → **resuelta**: `apicountries.com` (sin clave). `[CONFIRMADO]`
  2. Actualizar `README_Postman_GeoExplore.md` y `proceso.md` (tarea `K-05`) alineados al endpoint elegido → completado para `README_Postman_GeoExplore.md` y `DECISIONS.md` (2026-12-09).

---

## ADR-005: Estado explícito en `ExplorerScreen` en lugar de `FutureBuilder` directo en `build()`
- **Estado:** Aceptada `[DECISIÓN EXISTENTE / proceso.md]`
- **Contexto:** R5 permite `FutureBuilder` o estado propio para carga/error/reintento.
- **Decisión:** Usar `StatefulWidget` con campos `_countries`, `_isLoading`, `_errorMessage`, `_activeQuery`, disparado desde `initState()` y protegido con `if (!mounted) return;`.
- **Justificación:** Evita el error clásico de re-disparar la petición HTTP cada vez que `build()` se ejecuta al cambiar un favorito o escribir en el formulario.

---

## ADR-006: Arquitectura portable de dos repositorios (`DES_APLIC_MOVIL` + `geo_explore`)
- **Estado:** Aceptada `[PROPUESTA NUEVA]`
- **Contexto:** El estudiante necesita un sistema de conocimiento y AI Skills independiente de plataforma sin contaminar el repositorio público entregable `geo_explore`.
- **Decisión:** Alojar `AGENTS.md`, `docs/project/`, `docs/continuity/`, `skills/` y `adapters/` en `DES_APLIC_MOVIL`, manteniendo `geo_explore` limpio exclusivamente para el proyecto Flutter y sus entregables públicos (Anexo A).
- **Justificación:** Preserva la limpieza de `geo_explore` exigida por `proceso.md` y permite que cualquier agente de IA retome el desarrollo con continuidad verificable.

---

## ADR-007: Retiro de la dependencia no planificada `material_ui`
- **Estado:** Superada (revertida) `[2026-12-09]`
- **Contexto:** Al verificar `geo_explore` (2026-12-09) se detectó una dependencia directa `material_ui: ^1.1.0` (resuelta a `1.13.0`) que parecía ajena al stack académico. `lib/main.dart` y `test/widget_test.dart` importan `package:material_ui/material_ui.dart` en lugar de `package:flutter/material.dart`. `[VERIFICADO EN CÓDIGO]`
- **Decisión original (2026-12-09):** Eliminar `material_ui` de `pubspec.yaml`, reemplazar los imports por `package:flutter/material.dart` y restaurar la plantilla estándar (tarea `T-05.1`). Aprobada por el usuario.
- **Resultado:** La eliminación se aplicó en `geo_explore` y se re-ejecutó `flutter analyze`, que reportó **2 issues** de deprecación: `package:flutter/material.dart` está **deprecado desde Flutter v3.47.0-0.0.pre** y el SDK recomienda `material_ui`. Por tanto, la decisión se **revirtió** con `git restore` y se mantiene `material_ui`. `[VERIFICADO 2026-12-09]`
- **Conclusión:** ADR-007 superada por ADR-008.

---

## ADR-008: `material_ui` como librería Material estándar en Flutter 3.50.2
- **Estado:** Aceptada `[VERIFICADO 2026-12-09]`
- **Contexto:** En el SDK instalado (`Flutter 3.50.2`, `Dart 3.14.2`), `package:flutter/material.dart` está deprecado. Al retirar `material_ui` (ADR-007) y volver a `material.dart`, `flutter analyze` reportó:
  - `info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre` (en `lib/main.dart` y `test/widget_test.dart`).
- **Decisión:** Mantener la dependencia `material_ui: ^1.1.0` (resuelta a `1.13.0`) y los imports `package:material_ui/material_ui.dart`. Es la librería Material vigente para esta versión del SDK, no una dependencia ajena al plan.
- **Verificación (2026-12-09) `[VERIFICADO]`:** con `material_ui` presente, `flutter analyze` → "No issues found!" y `flutter test` → "All tests passed!". Working tree de `geo_explore` limpio.
