# REQUIREMENTS.md — Requisitos Funcionales, No Funcionales y de Colaboración

> **Fuente autoritativa:** [`Actividad_int_1/Actividad_Integradoradocx.docx`](../../Actividad_int_1/Actividad_Integradoradocx.docx). `[CONFIRMADO EN DOCS]`  
> Cualquier adaptación técnica existente en [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md) se marca explícitamente como `[DECISIÓN EXISTENTE]`.

---

## 1. Requisitos Técnicos Mínimos (R1–R8)

| Código | Nombre | Requisito académico mínimo `[CONFIRMADO EN DOCS]` | Implementación definida para GeoExplore `[DECISIÓN EXISTENTE / proceso.md]` | Criterio de verificación objetivo |
|---|---|---|---|---|
| **R1** | Pantallas y navegación | Al menos **3 pantallas** (inicio/lista, detalle y una adicional), con `Navigator` o `go_router` y paso de datos entre pantallas. | 1) `ExplorerScreen` (inicio/listado), 2) `CountryDetailScreen` (recibe objeto `Country` vía `Navigator.push` + `MaterialPageRoute`), 3) `FavoritesScreen`. | Navegación fluida entre las 3 pantallas transfiriendo el `Country` seleccionado sin pérdida de datos. |
| **R2** | Consumo de API REST | Paquete `http` o `dio`, peticiones asíncronas con `async`/`await` y manejo de `Future`. | `CountryService` usando `package:http`, `async`/`await`, `Future<List<Country>>`, timeout (12 s) y decodificación UTF-8 (`utf8.decode(response.bodyBytes)`). Endpoint confirmado: `apicountries.com` (sin clave) (ver ADR-004). | Petición real HTTPS devuelve lista de países y maneja `200`, `404` y errores de red. |
| **R3** | Modelos de datos | Clases modelo con `fromJson` (y `toJson` si aplica) y null safety correcto. | Clase `Country` inmutable en `lib/models/country.dart` con `Country.fromJson()` seguro ante nulos/tipos mixtos (`apicountries`, esquema v2) y `toJson()`. | Pruebas unitarias en `test/country_model_test.dart` validando JSON completo, campos nulos/ausentes y `toJson()`. |
| **R4** | Listas dinámicas | `ListView.builder` o `GridView.builder` con tarjetas personalizadas. | `ListView.builder` en `ExplorerScreen` y `FavoritesScreen` renderizando tarjetas personalizadas `CountryCard` (bandera PNG, nombre, capital, región y botón favorito). | Lista generada dinámicamente desde la API sin desbordamientos (`overflow`) en nombres largos. |
| **R5** | Estados de carga y error | Indicador de carga, mensaje de error y botón de reintento (`FutureBuilder` o estado propio). | Estado propio explícito en `ExplorerScreen` + widgets reutilizables `LoadingView` (`CircularProgressIndicator`), `ErrorView` (mensaje claro + botón `"Reintentar"`) y vista de estado vacío (`"Ver todos"` / limpiar). | Verificación manual (modo avión / sin internet, recuperación con Reintentar, búsqueda `"zzzzz"` sin resultados). |
| **R6** | Persistencia local | Guardar favoritos o preferencias con `shared_preferences`, `sqflite` o `hive`. | `FavoritesProvider` persistiendo lista de códigos (`alpha3Code`) en `shared_preferences` (`_storageKey = 'favorite_country_codes'`). | Cerrar completamente la app (no Hot Restart), reabrir y comprobar que los favoritos persisten. |
| **R7** | Formulario con validación | `Form` + `TextFormField` con al menos **2 reglas de validación** (búsqueda, filtro o registro). | `SearchForm` con `GlobalKey<FormState>`, `TextFormField` y **3 reglas**: 1) no vacío, 2) mínimo 2 caracteres, 3) solo letras, espacios, guiones y apóstrofos (`RegExp`). | Enviar vacío, 1 carácter y números muestra mensajes de error en rojo; entrada válida ejecuta búsqueda. |
| **R8** | Organización del código | Carpetas `models/`, `services/`, `screens/`, `widgets/`; **ningún archivo de pantalla mayor a 250 líneas**. | Estructura `lib/{models,services,providers,screens,widgets}/` + `main.dart`. Pantallas `< 250` líneas (objetivo 130–180). `flutter analyze` sin advertencias. | Conteo `wc -l lib/screens/*.dart` (`< 250` cada uno) y `flutter analyze` con 0 issues. |

---

## 2. Requisito de Investigación Aplicada `[CONFIRMADO EN DOCS]`

- **Tema seleccionado:** **Gestión de estado con `Provider`** (`ChangeNotifier` + `MultiProvider`), distinto al del resto del equipo. `[DECISIÓN EXISTENTE / proceso.md]`
- **Objetivo funcional:** Compartir el estado de favoritos en tiempo real entre `ExplorerScreen`, `CountryDetailScreen` y `FavoritesScreen` sin `setState` en cascada.
- **Requisitos documentales (Anexo A y Anexo B):**
  1. Qué problema resuelve (y diferencia conceptual frente a `shared_preferences`).
  2. Cómo se instala y configura (`pubspec.yaml`, `MultiProvider`).
  3. Fragmento de código clave explicado.
  4. Dificultades encontradas durante la implementación.
  5. Mínimo **3 fuentes consultadas** (formato APA en el PDF).

---

## 3. Requisitos de Requisitos No Funcionales y Calidad `[CONFIRMADO EN DOCS + UNIDAD_1]`

- **Nulabilidad segura (Sound Null Safety):** Prohibido usar operador `!` sobre datos externos/JSON sin validación previa; preferir `??`, `?.`, `tryParse` y tipos explícitos (`UNIDAD_1/Intro Dart/`).
- **Codificación:** Decodificación explícita UTF-8 para soportar acentos (`México`, `Perú`, `España`). `[DECISIÓN EXISTENTE]`
- **Responsividad:** Uso de `Expanded`, `maxLines`, `TextOverflow.ellipsis` y `SingleChildScrollView` cuando aplique para evitar `RenderFlex overflow`. `[PROPUESTA NUEVA]`
- **Seguridad básica:** Permiso `INTERNET` en `android/app/src/main/AndroidManifest.xml` para builds release, solo HTTPS, cero secretos/tokens en Git. `[DECISIÓN EXISTENTE + PROPUESTA NUEVA]`
- **Comprensión del código:** Todo código en `geo_explore` debe poder ser explicado por el estudiante en defensa oral; prohibido entregar proyecto contador por defecto. `[CONFIRMADO EN DOCS]`

---

## 4. Requisitos de Colaboración en GitHub (Equipo de 3) `[CONFIRMADO EN DOCS]`

| Regla | Exigencia exacta |
|---|---|
| Visibilidad y acceso | Repositorio público en GitHub; invitar a los 2 compañeros en **Settings → Collaborators** y enviar enlace al docente. |
| Commits propios | Mínimo **15 commits** reales y progresivos en `geo_explore` usando Conventional Commits (`feat:`, `fix:`, `refactor:`, `docs:`, `test:`, `chore:`). |
| Rotación de aportes | Equipo de 3 (A, B, C): cada uno aporta **1 mejora funcional** a un compañero y **1 mejora de calidad** al otro. |
| Flujo por PR enviado (x2) | 1) Abrir **Issue** en repo ajeno; 2) Rama `feature/<usuario>-<mejora>` o `fix/<usuario>-<mejora>`; 3) Mínimo **3 commits** reales en la rama; 4) Abrir **PR** con descripción, capturas antes/después y `Closes #<n>`; 5) Nunca hacer push directo a `main` ajeno ni merge del propio PR. |
| Revisión de PR recibidos (x2) | Dejar **>= 2 comentarios de revisión útiles y propios (NO generados por IA)** en cada PR recibido antes de aprobar y hacer merge como dueño. |
| Gestión de conflictos | Resolver conflictos entre involucrados y documentar al menos 1 conflicto real (o regla de protección de `main`) en el PDF. |

---

## 5. Documentos Relacionados

- Contexto del proyecto: [`PROJECT_CONTEXT.md`](PROJECT_CONTEXT.md)
- Arquitectura y mapeo a archivos: [`ARCHITECTURE.md`](ARCHITECTURE.md)
- Estrategia de pruebas: [`TESTING_STRATEGY.md`](TESTING_STRATEGY.md)
- Entregables académicos y rúbrica (30 pts): [`ACADEMIC_DELIVERABLES.md`](ACADEMIC_DELIVERABLES.md)
