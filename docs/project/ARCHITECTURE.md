# ARCHITECTURE.md — Arquitectura de GeoExplore

> **Alcance:** Define la arquitectura prevista de la aplicación Flutter en `/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/geo_explore`.  
> **Fuentes:** [`Actividad_Integradoradocx.docx`](../../Actividad_int_1/Actividad_Integradoradocx.docx) (R1–R8) y [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md) (diseño detallado).

---

## 1. Estilo Arquitectónico y Principios

GeoExplore sigue una **arquitectura por capas ligera enfocada en Flutter**, adecuada para nivel intermedio y orientada a defensa oral:

1. **Separación de responsabilidades (R8):**
   - `models/` — Entidades puras de dominio y serialización JSON (`Country`).
   - `services/` — Acceso a red y transformación HTTP → Modelos (`CountryService`).
   - `providers/` — Estado compartido de aplicación y coordinación con persistencia (`FavoritesProvider`).
   - `screens/` — Vistas completas de navegación (estrictamente `< 250` líneas cada archivo).
   - `widgets/` — Componentes visuales reutilizables y formularios validados.
2. **Separación Estado Compartido vs. Persistencia:**
   - `Provider` (`ChangeNotifier`) administra el **estado reactivo en memoria** entre las 3 pantallas.
   - `SharedPreferences` administra la **persistencia en disco** entre reinicios de la aplicación.
3. **Null Safety estricto:** Contratos claros desde el modelo (`Country`) para evitar fallos en widgets (`UNIDAD_1/`).

---

## 2. Estructura de Carpetas Destino (`geo_explore/`)

```text
geo_explore/
├── android/ ... ios/ ...         # Plataformas generadas por flutter create
├── assets/
├── docs/
│   └── screenshots/              # Capturas reales para README (Anexo A) y PDF (Anexo B)
├── lib/
│   ├── main.dart                 # MultiProvider + MaterialApp (Material 3) + home: ExplorerScreen
│   ├── models/
│   │   └── country.dart          # R3: Country (fromJson apicountries v2, toJson)
│   ├── services/
│   │   └── country_service.dart  # R2: CountryService (http.Client inyectable, UTF-8, timeout)
│   ├── providers/
│   │   └── favorites_provider.dart # Investigación (Provider) + R6 (SharedPreferences)
│   ├── screens/                  # R1 y R8 (< 250 líneas por archivo)
│   │   ├── explorer_screen.dart
│   │   ├── country_detail_screen.dart
│   │   └── favorites_screen.dart
│   └── widgets/                  # R4, R5, R7, R8
│       ├── country_card.dart
│       ├── search_form.dart
│       ├── loading_view.dart
│       └── error_view.dart
├── test/
│   ├── country_model_test.dart   # Pruebas unitarias del modelo (y opcionalmente servicio)
│   └── widget_test.dart          # Ajustado o reemplazado para montar la app real
├── analysis_options.yaml
├── pubspec.yaml                  # http, provider, shared_preferences
└── README.md                     # Anexo A (10 apartados obligatorios)
```

---

## 3. Flujo de Datos y Navegación

```text
┌─────────────────────────────────────────────────────────────────────────┐
│                             MultiProvider                               │
│                  FavoritesProvider (ChangeNotifier)                     │
│             ↕ carga/guarda List<String> (alpha3Code/cioc)               │
│                          SharedPreferences                              │
└───────────────▲────────────────────▲────────────────────▲───────────────┘
                │ watch/Selector     │ read/watch         │ watch
┌───────────────┴──────┐   push    ┌─┴──────────────────┐ │
│   ExplorerScreen     ├──────────►│CountryDetailScreen │ │
│ - SearchForm (R7)    │ (Country) │ - Bandera, detalle │ │
│ - LoadingView (R5)   │           │ - Toggle favorito  │ │
│ - ErrorView (R5)     │           └────────────────────┘ │
│ - ListView.builder   │   push    ┌──────────────────────┴──┐
│   + CountryCard (R4) ├──────────►│    FavoritesScreen      │
└──────────┬───────────┘ (all/list)│ - Filtra favoriteCodes  │
           │                       │ - ListView.builder (R4) │
           ▼                       └─────────────────────────┘
┌──────────────────────┐
│   CountryService     │  GET /countries | /name/{query} (UTF-8, 12s timeout)
│   (package:http)     ├─────────────────────────────────────────────────────► API Países
└──────────┬───────────┘
           │ mapea JSON seguro
           ▼
    List<Country> (R3)
```

---

## 4. Diseño de Componentes Clave

### 4.1 Modelo `Country` (`lib/models/country.dart`)
- Campos obligatorios no anulables con valores de respaldo seguros en `fromJson`:
  - `code` (`String`): proveniente de `alpha3Code` (fallback `cioc`).
  - `name` (`String`), `officialName` (`String`).
  - `flagUrl` (`String`): `flags['png']`.
  - `capital` (`String`): string directo de apicountries, fallback `'Sin capital'`.
  - `region` (`String`), `subregion` (`String`).
  - `population` (`int`): conversión segura `(json['population'] as num?)?.toInt() ?? 0`.
  - `languages` (`List<String>`), `currencies` (`List<String>`): listas de objetos de apicountries (se extrae el `name` de cada idioma/moneda).

### 4.2 Servicio `CountryService` (`lib/services/country_service.dart`)
- Recibe `http.Client? client` opcional en constructor para facilitar pruebas con `MockClient` (`PROPUESTA NUEVA` reforzando recomendación de `proceso.md`).
- Endpoints:
  - `fetchAllCountries()` → `GET $_baseUrl/countries`
  - `searchCountries(String query)` → `GET $_baseUrl/name/${Uri.encodeComponent(query.trim())}` (retorna `[]` ante `404` para disparar estado vacío de R5).
- Manejo de errores: `TimeoutException` (12 s), `SocketException`, códigos HTTP distintos de `200`/`404` → `Exception` con mensaje descriptivo en español.

### 4.3 Estado y Persistencia `FavoritesProvider` (`lib/providers/favorites_provider.dart`)
- Almacena `final Set<String> _favoriteCodes = {};` bajo clave `'favorite_country_codes'`.
- `loadFavorites()`: lee `SharedPreferences` y usa `addAll` (no `clear`) para evitar condiciones de carrera si el usuario marcó un favorito antes de que termine la carga asíncrona.
- `toggleFavorite(String code)`: actualización optimista en memoria + `notifyListeners()` + persistencia asíncrona; revierte y re-notifica si `setStringList` falla.
- **Nota arquitectónica sobre `FavoritesScreen`:** Si `FavoritesScreen` recibe `allCountries` desde `ExplorerScreen`, debe contemplarse qué ocurre si `allCountries` está vacío (ej. tras un error de red al abrir) o si se añade una caché ligera opcional (`DECISIONS.md`).

### 4.4 Pantallas y Widgets (Límite `< 250` líneas — R8)
- `ExplorerScreen`: usa estado explícito (`_countries`, `_isLoading`, `_errorMessage`, `_activeQuery`) invocado en `initState()` y protegido con `if (!mounted) return;` antes de `setState()`, evitando el antipatrón de recrear un `Future` dentro de `build()`.
- `CountryCard`: usa `Expanded` para la columna de texto + `maxLines: 1, overflow: TextOverflow.ellipsis` + `Selector<FavoritesProvider, bool>` en el ícono de favorito para reconstrucción granular.
- `SearchForm`: `Form` + `TextFormField` con `GlobalKey<FormState>` y 3 validaciones (no vacío, `>= 2` caracteres, regex de letras/espacios/guiones/apóstrofos).

---

## 5. Documentos Relacionados

- Registro de decisiones (incluyendo API y estado): [`DECISIONS.md`](DECISIONS.md)
- Estándares de código y límites: [`QUALITY_STANDARDS.md`](QUALITY_STANDARDS.md)
- Requisitos R1–R8: [`REQUIREMENTS.md`](REQUIREMENTS.md)
