# PROJECT_CONTEXT.md — Contexto General de GeoExplore

## 1. Identidad y Propósito

- **Proyecto:** **GeoExplore** — Aplicación móvil exploradora de países. `[CONFIRMADO EN DOCS]`
- **Contexto académico:** Actividad Integradora (30 puntos), asignatura **Programación para Dispositivos Móviles (Programación IV / COM371)**, **Universidad Ecotec** (`ecoteconline.edu.ec`), docente **Gregorio Cruz**. `[CONFIRMADO EN DOCS]`
- **Estudiante / Propietario del repo:** Josue Chiriboga (`@JoseChiribogaMite` en GitHub). `[DECISIÓN EXISTENTE / REPORTADO EN proceso.md]` *(Confirmado parcialmente por `origin` de `DES_APLIC_MOVIL`: `https://github.com/JoseChiribogaMite/DES_APPS_MOVIL.git` `[VERIFICADO EN REPO]`)*.
- **Propósito de la app:** Consultar países desde una API REST pública, mostrar listados dinámicos, permitir búsqueda validada, visualizar detalle del país, gestionar favoritos compartidos entre pantallas y persistir favoritos localmente tras cerrar la app. `[CONFIRMADO EN DOCS]`

---

## 2. Alcance y Límites del Proyecto

### Qué SÍ incluye
1. **Aplicación móvil Flutter (`geo_explore`)** cumpliendo requisitos técnicos **R1–R8** (`>= 3` pantallas, API REST, modelos null-safe, listas dinámicas, estados de carga/error/vacío/reintento, persistencia local, formulario con `>= 2` validaciones, arquitectura modular con pantallas `< 250` líneas). `[CONFIRMADO EN DOCS]`
2. **Componente de investigación aplicada:** Gestión de estado con **Provider** (`ChangeNotifier` + `MultiProvider`) compartiendo favoritos entre pantallas sin `setState` en cascada, documentado con `>= 3` fuentes. `[DECISIÓN EXISTENTE / REPORTADO EN proceso.md]`
3. **Colaboración en GitHub (equipo de 3):** Repo público, 2 colaboradores invitados, `>= 15` commits propios, 2 Issues abiertos y 2 PR enviados (`>= 3` commits c/u: 1 mejora funcional + 1 mejora de calidad) a compañeros, y 2 PR recibidos/revisados (`>= 2` comentarios humanos útiles c/u) y fusionados por el dueño. `[CONFIRMADO EN DOCS]`
4. **Entregables finales:** `README.md` con los 10 apartados del Anexo A, APK en GitHub Releases (o video de 2–3 min), e informe PDF individual `AI_Chiriboga_Josue.pdf` (8–15 páginas, Anexo B) con Declaración de Uso de IA firmada. `[CONFIRMADO EN DOCS]`

### Qué NO incluye
- Autenticación de usuarios ni backend propio. `[CONFIRMADO EN DOCS]`
- Uso de tecnologías que reemplacen lo exigido académicamente o paquetes innecesarios no justificados. `[CONFIRMADO EN DOCS]`
- Generación automática de comentarios de revisión de PR por IA o entrega de código que el estudiante no comprenda/pueda explicar. `[CONFIRMADO EN DOCS]`

---

## 3. Stack Tecnológico

| Capa | Tecnología elegida | Estado | Fuente |
|---|---|---|---|
| Framework y lenguaje | **Flutter** y **Dart** (Sound Null Safety) | Confirmado; `Flutter 3.50.2` (stable) / `Dart 3.14.2` **verificado por ejecución** del SDK en `/home/cideif/development/flutter` `[VERIFICADO]` | `Actividad_Integradoradocx.docx`, `proceso.md` |
| Consumo HTTP | **`http`** (en lugar de `dio`) | Decisión en `proceso.md` | `proceso.md` Paso 2 |
| Gestión de estado (Investigación) | **`provider`** (`ChangeNotifierProvider` / `MultiProvider`) | Decisión en `proceso.md` | `proceso.md` Paso 5 |
| Persistencia local (R6) | **`shared_preferences`** (lista de códigos de país) | Decisión en `proceso.md` | `proceso.md` Paso 5 |
| API REST externa | **APICountries** (`https://www.apicountries.com`, redirige a `countries.dev`) — gratuita y **sin API key** | Confirmada por el usuario (2026-12-09, Opción B). REST Countries `v3.1` retirada | `proceso.md` Paso 2–3, `DECISIONS.md` (ADR-004) |
| Control de versiones | **Git** y **GitHub** (Conventional Commits, ramas, Issues, PR) | Confirmado | `Actividad_Integradoradocx.docx` |

---

## 4. Clasificación Epistémica del Estado Actual

> **Fase actual del proyecto:** en `geo_explore`, **13 commits** (hasta `a1d814e` capturas; incluye fix+tests en `49443eb`). **README.md escrito** (Anexo A, 10 apartados) y **11 capturas** listas. Pendiente de commit: README + borrado de `captura_02.png`. Faltan: APK/Release (T-22), colaboración (Paso 14, bloqueado por T-02) y **2 commits para el mínimo de 15**. En `DES_APLIC_MOVIL`, la **Infraestructura de Conocimiento está completada** (10 documentos + 13 Skills + continuidad + adaptadores).

### A. Información confirmada por documentos oficiales (`Actividad_Integradoradocx.docx`, `UNIDAD_1/`, `UNIDAD_2/`)
- Rúbrica de 30 puntos (16 app/investigación, 8 colaboración GitHub, 6 documentación).
- Requisitos R1–R8, reglas de colaboración en equipo de 3, Anexos A y B, y plantilla de declaración de IA.
- Convenciones de Dart enseñadas en clase (`UNIDAD_1/Intro Dart/`): Sound Null Safety estricto, evitar `!` sin validación, uso de `??`, `?.`, `tryParse`.

### B. Información verificada directamente en el código/repo actual (`DES_APLIC_MOVIL`)
- Rama actual `main`, 3 commits (`cf23f1d`, `66e3b87`, `1500510`), remoto `https://github.com/JoseChiribogaMite/DES_APPS_MOVIL.git`.
- Presencia de `Actividad_int_1/` (`Actividad_Integradoradocx.docx`, `proceso.md` modificado localmente sin commit, `readme_app_actint1.md`, `readme_explicacion.md`, `README_Postman_GeoExplore.md`, 3 imágenes en `geoexplore_readme_assets/`).
- Presencia de `UNIDAD_1/` (incluido `laboratorio_1_variables_null_safety.dart`) y `UNIDAD_2/`.
- **No existe código fuente de la app Flutter GeoExplore dentro de `DES_APLIC_MOVIL`**.

### C. Información verificada en `geo_explore` en esta sesión (2026-12-09) `[VERIFICADO EN CÓDIGO]`
- `geo_explore` es accesible y `git log` muestra **11 commits** (hasta `0e980ae`). Los **Pasos 1–10** de `proceso.md` están commiteados. *Nota: `0e980ae` (Paso 10) tiene mensaje duplicado con `6ac3721` (Paso 9).*
- `pubspec.yaml`: `sdk ^3.14.2` y dependencias `http ^1.6.0`, `provider ^6.1.5+1`, `shared_preferences ^2.5.6` presentes.
- `android/app/src/main/AndroidManifest.xml` ya contiene `<uses-permission android:name="android.permission.INTERNET"/>`.
- `lib/` contiene `main.dart` (`GeoExploreApp` + `MultiProvider`), `models/country.dart`, `services/country_service.dart`, `providers/favorites_provider.dart`, `widgets/` (`loading_view`, `error_view`, `country_card`, `search_form`) y `screens/` (`explorer_screen`, `country_detail_screen`, `favorites_screen`). `test/` con `widget_test.dart`, `country_model_test.dart`, `country_service_test.dart` y `favorites_provider_test.dart` (17 tests). `flutter analyze` 0 issues y `flutter test` OK.
- **Hallazgo (resuelto):** `material_ui: ^1.1.0` (resuelta a `1.13.0`) es la librería Material **vigente** en Flutter 3.50.2. `flutter analyze` reporta `package:flutter/material.dart` como deprecado (desde v3.47.0-0.0.pre) y recomienda `material_ui`. Se mantiene `material_ui` (ADR-008). `[VERIFICADO 2026-12-09]`
- Toolchain **verificado por ejecución real** (2026-12-09): `flutter --version` → `Flutter 3.50.2 (stable) · Dart 3.14.2 · DevTools 2.61.0`; `flutter analyze` → "No issues found!"; `flutter test` → "All tests passed!"; `flutter doctor` → "No issues found!" (Android SDK 36, 2 dispositivos). SDK en `/home/cideif/development/flutter`, SDK Android en `/home/cideif/development/android`.

### D. Información pendiente de confirmar
- Identidad de los compañeros B y C (nombres completos, usuarios de GitHub, URLs de repositorios, temas de investigación elegidos para evitar duplicados y asignación de rotación A/B/C).
- Fecha y hora límite oficial de entrega de la Actividad Integradora en el aula virtual.
- Visibilidad pública real de `geo_explore` en GitHub y estado del toolchain (`flutter doctor`), aún pendientes de re-verificación con shell.
- ~~Decisión final sobre la API~~ → **resuelta: `apicountries.com` (sin clave)**. `[RESUELTO 2026-12-09]`
- ~~Decisión del usuario sobre el retiro de `material_ui` (ADR-007)~~ → **superada**: se mantiene `material_ui` (ADR-008). `[RESUELTO 2026-12-09]`

---

## 5. Documentos Relacionados

- Reglas obligatorias para agentes: [`PROJECT_RULES.md`](PROJECT_RULES.md)
- Requisitos detallados R1–R8: [`REQUIREMENTS.md`](REQUIREMENTS.md)
- Planificación y fases: [`ROADMAP.md`](ROADMAP.md)
- Tareas actuales: [`TASKS.md`](TASKS.md)
- Decisiones técnicas: [`DECISIONS.md`](DECISIONS.md)
