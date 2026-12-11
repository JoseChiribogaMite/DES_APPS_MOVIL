# TASKS.md — Tablero de Tareas de GeoExplore

> **Regla de oro:** Ninguna tarea puede marcarse como `[x]` Completada sin **evidencia verificable** registrada en [`docs/continuity/SESSION_LOG.md`](../continuity/SESSION_LOG.md) tras el último cambio.  
> **Leyenda:** `[x]` Completada con evidencia | `[-]` En progreso | `[ ]` Pendiente | `[!]` Bloqueada / Pendiente de confirmación.

---

## 1. Infraestructura de Conocimiento y Portabilidad (`DES_APLIC_MOVIL`)

| ID | Tarea | Estado | Evidencia / Responsable |
|---|---|---|---|
| **K-01** | Analizar documentos académicos y estado de `DES_APLIC_MOVIL` | `[x]` | Sesión #001 — Lectura directa de `Actividad_Integradoradocx.docx`, `proceso.md`, `readme_*.md`, `UNIDAD_1/`, `UNIDAD_2/` |
| **K-02** | Crear memoria técnica central (`docs/project/*.md`, 10 documentos) | `[x]` | Sesión #001 — Archivos creados en `docs/project/` |
| **K-03** | Crear sistema de 13 AI Skills portables (`skills/`) | `[x]` | Sesión #001 — Archivos creados en `skills/` |
| **K-04** | Crear adaptadores por plataforma (`AGENTS.md`, `CLAUDE.md`, Copilot, Cursor, `adapters/`) y continuidad (`docs/continuity/`) | `[x]` | Sesión #001 — Archivos creados y validados |
| **K-05** | Revisar/decidir sobre cambio sin commit en `Actividad_int_1/proceso.md` y desalineación con `README_Postman_GeoExplore.md` | `[x]` | Resuelta: se adopta `apicountries.com` (Opción B). `README_Postman_GeoExplore.md` y `DECISIONS.md` ADR-004 alineados (2026-12-09) |
| **K-06** | Completar el sistema de Skills (10–13), infraestructura de continuidad (`docs/continuity/`) y adaptadores por plataforma | `[x]` | Sesión #002 — 4 Skills + `HANDOFF_TEMPLATE.md` + `SESSION_LOG.md` + 4 adaptadores creados y validados |

---

## 2. Fase 1 — Planificación y Base del Repositorio (`geo_explore`)

| ID | Tarea | Estado | Skill aplicable | Dependencia / Bloqueo |
|---|---|---|---|---|
| **T-01** | Verificar estado real del directorio `geo_explore` y toolchain (`flutter doctor`, `git log`) | `[x]` | `01-project-diagnosis` | Sesión #002 — `git log` = 3 commits; `flutter --version` 3.50.2/Dart 3.14.2, `analyze` 0 issues, `test` OK, `flutter doctor` sin issues (Android SDK 36, 2 dispositivos) |
| **T-02** | Confirmar equipo de 3 estudiantes (integrantes B y C), usuarios GitHub, URLs, tema de investigación único y rotación A/B/C | `[!]` | `03-planning-and-roadmap` | Deferida por el usuario hasta terminar la app (2026-12-09); identidad de B/C pendiente |
| **T-03** | Verificar repo público `geo_explore` en GitHub, invitar colaboradores B y C y enviar URL al docente | `[ ]` | `03-planning-and-roadmap` | T-02 |
| **T-04** | Ejecutar `flutter create . --project-name geo_explore --overwrite` y verificar `android.permission.INTERNET` | `[x]` | `05-flutter-architecture` | Completado: commits `a323ac9` (create) y `cf3db60` (deps). `INTERNET` ya presente en el manifest `[VERIFICADO]` |
| **T-05** | Instalar `http`, `provider`, `shared_preferences` y validar respuesta real de API (`apicountries.com` vs `restcountries`) | `[x]` | `07-rest-api-integration` | Dependencias instaladas (commit `cf3db60`). API `apicountries.com` validada en vivo: `/countries` 200 (250), `/name/{q}` 200/404, `/alpha/{code}` 200 `[VERIFICADO]` |
| **T-05.1** | Resolver la dependencia `material_ui` (retirar vs. mantener) | `[x]` | `05-flutter-architecture` | Resuelta (2026-12-09): se **mantiene** `material_ui` — el SDK Flutter 3.50.2 depreca `material.dart`. ADR-007 superada (ADR-008); `flutter analyze` limpio `[VERIFICADO]` |

---

## 3. Fase 2 — Desarrollo Individual (`geo_explore`, R1–R8 + Provider)

| ID | Tarea | Requisito | Estado | Skill aplicable | Dependencia |
|---|---|---|---|---|---|
| **T-06** | Implementar `lib/models/country.dart` (`fromJson` null-safe, `toJson`) | R3 | `[x]` | `07-rest-api-integration` | Completado 2026-12-09: modelo verificado (`flutter analyze` 0 issues, 143 líneas) y commiteado (`2295314`). Tests en T-15 |
| **T-07** | Implementar `lib/services/country_service.dart` (`fetchAllCountries`, `searchCountries`, UTF-8, timeout, `http.Client?`) | R2 | `[x]` | `07-rest-api-integration` | Completado 2026-12-09: commiteado (`e353ed6`). Tests en T-15 |
| **T-08** | Implementar `lib/providers/favorites_provider.dart` (`ChangeNotifier` + `SharedPreferences`) | R6, Inv. | `[x]` | `08-state-and-persistence` | Completado 2026-12-09: commiteado (`d55921a`). Integración en `MultiProvider` (T-13) y pruebas (T-15) pendientes |
| **T-09** | Crear widgets `LoadingView`, `ErrorView` y `CountryCard` | R4, R5, R8 | `[x]` | `04-ux-ui-design` / `06-flutter-dart-development` | Completado 2026-12-09: commiteado (`3f4e8cf`). `CountryCard` usa `Selector` para el botón favorito |
| **T-10** | Crear formulario validado `SearchForm` (`>= 2` reglas, `Form` + `TextFormField`) | R7, R8 | `[x]` | `06-flutter-dart-development` | Completado 2026-12-09: commiteado (`0bdf518`), 3 reglas |
| **T-11** | Implementar `ExplorerScreen` (`initState`, lista dinámica, estados R5, `< 250` líneas) | R1, R4, R5, R8 | `[x]` | `06-flutter-dart-development` | Completado 2026-12-09: commiteado (`8996e08`, 147 líneas < 250). Botón favoritos en T-13 |
| **T-12** | Implementar `CountryDetailScreen` y navegación con paso de `Country` | R1, Inv. | `[x]` | `06-flutter-dart-development` | Completado 2026-12-09: commiteado (`6ac3721`) |
| **T-13** | Implementar `FavoritesScreen` e integrar `MultiProvider` en `main.dart` | R1, R6, Inv. | `[x]` | `08-state-and-persistence` | Completado 2026-12-09: commiteado (`0e980ae`). NOTA: mensaje del commit duplicado con Paso 9 (ver SESSION_LOG #013) |
| **T-14** | Ejecutar pruebas manuales R5/R6/R7 (sin internet, reintento, vacío, cierre total app) y refinar UX | R5, R6, R7 | `[ ]` | `09-testing-and-qa` | T-13 |
| **T-15** | Escribir pruebas en `test/country_model_test.dart` (y ajustar `test/widget_test.dart`) y pasar `flutter test` | R3, QA | `[-]` | `09-testing-and-qa` | Tests creados (modelo + servicio + provider, 17 tests) y `flutter test` pasa al 100%. Incluye fix de `_sortByName` en `country_service.dart`. Pendiente de commit |
| **T-16** | Auditar límite `< 250` líneas/pantalla, `flutter analyze` = 0 advertencias, seguridad móvil y `>= 15` commits propios | R8, Sec | `[-]` | `10-code-review` / `11-mobile-security` | Auditoría Paso 13 ejecutada 2026-12-10: pantallas 171/144/120 ✓, analyze 0 ✓, test +17 ✓, sin secretos ✓. Falta: `>= 15` commits (actual 11) y revisión completa Skill 11 |

---

## 4. Fase 3 — Colaboración Cruzada en GitHub (8 puntos)

| ID | Tarea | Estado | Skill aplicable | Dependencia |
|---|---|---|---|---|
| **T-17** | Abrir 2 Issues (1 en repo de B, 1 en repo de C) según rotación oficial | `[ ]` | `03-planning-and-roadmap` | T-02, T-16 |
| **T-18** | Aportar PR funcional en repo asignado (`feature/<user>-<mejora>`, `>= 3` commits, `Closes #n`, capturas antes/después) | `[ ]` | `06-flutter-dart-development` | T-17 |
| **T-19** | Aportar PR de calidad en repo asignado (`fix/<user>-<mejora>`, `>= 3` commits, `Closes #n`, capturas antes/después) | `[ ]` | `10-code-review` | T-17 |
| **T-20** | Revisar 2 PR recibidos en `geo_explore` (`>= 2` comentarios humanos NO IA c/u) y fusionar a `main` tras pruebas locales | `[ ]` | `10-code-review` | PRs de B y C |

---

## 5. Fase 4 — Cierre y Entregables Académicos (6 puntos + Verificación)

| ID | Tarea | Estado | Skill aplicable | Dependencia |
|---|---|---|---|---|
| **T-21** | Capturar pantallas reales post-merge en `docs/screenshots/` (explorador, búsqueda, detalle, favoritos, cargando, error, persistencia) | `[ ]` | `12-academic-documentation` | T-20 |
| **T-22** | Generar APK `--release` y publicar Release `v1.0.0` en GitHub (o grabar video 2–3 min) | `[ ]` | `13-delivery-validation` | T-20 |
| **T-23** | Completar `README.md` de `geo_explore` con los 10 apartados del Anexo A | `[-]` | `12-academic-documentation` | README escrito 2026-12-10 (161 líneas, 10 apartados + 11 capturas). Placeholders de equipo/colaboración/APK pendientes. Sin commitear |
| **T-24** | Redactar informe PDF `AI_Chiriboga_Josue.pdf` (8–15 págs, Anexo B, fuentes APA, Declaración de IA firmada) | `[ ]` | `12-academic-documentation` | T-18, T-19, T-20, T-23 |
| **T-25** | Validación final de entrega (rúbrica 30 pts, enlace público, freeze de `main`, subida del PDF al aula virtual) | `[ ]` | `13-delivery-validation` | T-24 |
