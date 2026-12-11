# ROADMAP.md — Planificación, Fases y Dependencias

> **Fuentes:** [`Actividad_Integradoradocx.docx`](../../Actividad_int_1/Actividad_Integradoradocx.docx) (4 etapas oficiales) y [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md) (plan operativo de 16 commits).

---

## 1. Etapas Oficiales de la Actividad (Plazo académico: 1 semana) `[CONFIRMADO EN DOCS]`

```text
[Etapa 1: Planificación]
        │  (equipo de 3, API confirmada, repo público + 2 colaboradores, flutter create)
        ▼
[Etapa 2: Desarrollo Individual]
        │  (R1–R8 + Provider + pruebas + flutter analyze + README borrador + >=15 commits)
        ▼
[Etapa 3: Colaboración Cruzada]
        │  (2 Issues + 2 PR enviados >=3 commits c/u + 2 PR recibidos con >=2 comentarios humanos + merges)
        ▼
[Etapa 4: Cierre y Entrega]
           (capturas post-merge, APK Release/video, README Anexo A completo, PDF Anexo B + Declaración IA)
```

---

## 2. Mapa Detallado de Pasos y Plan de 16 Commits en `geo_explore` `[DECISIÓN EXISTENTE / proceso.md]`

> **Estado actual:** Commit #1 (`beca83ce`: `"estructura base del proyecto"`) reportado en `proceso.md` como existente; pendiente de verificación directa en `geo_explore`.

| Etapa | Paso (`proceso.md`) | Hito / Entregable | Commit planificado (Conventional Commits) | Requisitos cubiertos | Dependencias |
|---|---|---|---|---|---|
| **0 (Base)** | Diagnóstico | Commit inicial reportado | `estructura base del proyecto` *(ya reportado)* | Base | — |
| **1. Planificación** | Pre-código | Equipo de 3, rotación A/B/C, colaboradores en GitHub y enlace al docente | — *(gestión GitHub)* | Colab. | Confirmar equipo B y C |
| **1. Planificación** | Paso 1 | Inicializar Flutter (`flutter create . --project-name geo_explore --overwrite`) + permiso `INTERNET` Android | `chore: initialize flutter project files and gitignore` | R8, Base | Acceso a `geo_explore` |
| **1. Planificación** | Paso 2 | Instalar `http`, `provider`, `shared_preferences` y verificar API con `curl` / Postman | `chore: configure http, provider and shared_preferences dependencies` | R2, R6, Inv. | Paso 1 + ADR-004 |
| **2. Desarrollo** | Paso 3 | Modelo `Country` con `fromJson` null-safe y `toJson` | `feat: create Country data model with null-safe fromJson` | R3 | Paso 2 |
| **2. Desarrollo** | Paso 4 | `CountryService` con `fetchAllCountries`, `searchCountries`, UTF-8 y timeout | `feat: implement CountryService for REST Countries API` | R2 | Paso 3 |
| **2. Desarrollo** | Paso 5 | `FavoritesProvider` + `SharedPreferences` | `feat: add FavoritesProvider with shared_preferences persistence` | R6, Inv. | Paso 2 |
| **2. Desarrollo** | Paso 6 | Widgets `LoadingView`, `ErrorView`, `CountryCard` | `feat: create reusable loading, error and country card widgets` | R4, R5, R8 | Pasos 3, 5 |
| **2. Desarrollo** | Paso 7 | Formulario `SearchForm` (`>= 2` reglas de validación) | `feat: add validated SearchForm widget with validation rules` | R7, R8 | Paso 1 |
| **2. Desarrollo** | Paso 8 | `ExplorerScreen` (`initState`, lista dinámica, estados R5, `< 250` líneas) | `feat: implement ExplorerScreen with dynamic country list` | R1, R4, R5, R8 | Pasos 4, 6, 7 |
| **2. Desarrollo** | Paso 9 | `CountryDetailScreen` + navegación con `Country` | `feat: implement CountryDetailScreen and navigation from list` | R1, Inv. | Pasos 5, 8 |
| **2. Desarrollo** | Paso 10 | `FavoritesScreen` + `MultiProvider` en `main.dart` | `feat: implement FavoritesScreen and integrate MultiProvider` | R1, R6, Inv. | Pasos 5, 6, 9 |
| **2. Desarrollo** | Paso 11 | QA manual de carga, error sin red, reintento, vacío y persistencia | `fix: refine loading, error retry and empty search states` | R5, R6, R7 | Paso 10 |
| **2. Desarrollo** | Paso 12 | Pruebas unitarias (`test/country_model_test.dart`, reemplazo/ajuste `widget_test.dart`) | `test: add unit tests for Country model parsing` | QA, R3 | Paso 3, 11 |
| **2. Desarrollo** | Paso 13 | Auditoría R8 (`< 250` líneas/pantalla, `flutter analyze`, `flutter test`) | `refactor: verify screen line limits and fix analyzer warnings` | R8 | Pasos 10–12 |
| **3. Colaboración** | Paso 14a | 2 Issues + 2 PR enviados a compañeros (`>= 3` commits c/u, `Closes #n`, capturas antes/después) | *(En repositorios de compañeros B y C)* | Colab. (5+3 pts) | Repo propio funcional + equipo |
| **3. Colaboración** | Paso 14b | Revisar 2 PR recibidos (`>= 2` comentarios humanos c/u) y hacer merge a `main` | *(Commits de compañeros + merges en `geo_explore`)* | Colab. | Paso 13 + PRs recibidos |
| **4. Cierre** | Paso 15a | Capturas post-merge (`docs/screenshots/`), `README.md` (Anexo A) | `docs: complete README with screenshots, research and team info` | Anexo A | Paso 14b |
| **4. Cierre** | Paso 15b | Compilar APK `--release` (GitHub Release `v1.0.0`) o video demo, actualizar enlaces y resumen IA | `docs: update final release links and AI declaration summary` | Anexo A, Ejecución | Paso 15a |
| **4. Cierre** | Paso 15c | Informe PDF `AI_Chiriboga_Josue.pdf` (8–15 págs, Anexo B + Declaración IA firmada) y subida al aula virtual | *(Entrega fuera de GitHub)* | Anexo B | Paso 15b |

---

## 3. Gates de Salida entre Etapas

1. **Gate 1 → 2:** `geo_explore` inicializado con `flutter create`, dependencias instaladas, API verificada con `curl` y colaboradores invitados en GitHub.
2. **Gate 2 → 3:** R1–R8 implementados, `flutter analyze` = 0 advertencias, `flutter test` = 100% aprobado, todas las pantallas `< 250` líneas, `>= 15` commits en `main` (o 13–14 antes de los docs finales).
3. **Gate 3 → 4:** Los 2 PR enviados fusionados en repos ajenos y los 2 PR recibidos revisados (humano) y fusionados en `main` de `geo_explore`.
4. **Gate 4 (Entrega):** Capturas reales post-merge, Release APK o video activo, `README.md` 10/10 apartados, PDF 8–15 páginas revisado y freeze de `main` antes del cierre en el aula virtual.

---

## 4. Documentos Relacionados

- Tablero vivo de tareas: [`TASKS.md`](TASKS.md)
- Entregables y rúbrica detallada: [`ACADEMIC_DELIVERABLES.md`](ACADEMIC_DELIVERABLES.md)
- Estrategia de pruebas y script auditor: [`TESTING_STRATEGY.md`](TESTING_STRATEGY.md)
