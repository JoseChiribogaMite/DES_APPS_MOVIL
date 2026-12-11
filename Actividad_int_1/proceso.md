# Proceso Paso a Paso para Construir **GeoExplore**

Guía operativa y plan de desarrollo basado en:
- [Actividad_Integradoradocx.docx](file:///home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE%206%202026/DES_APLIC_MOVIL/Actividad_int_1/Actividad_Integradoradocx.docx)
- [readme_app_actint1.md](file:///home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE%206%202026/DES_APLIC_MOVIL/Actividad_int_1/readme_app_actint1.md)
- [readme_explicacion.md](file:///home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE%206%202026/DES_APLIC_MOVIL/Actividad_int_1/readme_explicacion.md)

Repositorio destino de la aplicación:
`/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/geo_explore` (`origin`: `https://github.com/JoseChiribogaMite/geo_explore.git`)

---

## 0. Diagnóstico inicial del repositorio `geo_explore`

Al revisar el repositorio `geo_explore` en el entorno actual, se observa lo siguiente:
- **Rama actual:** `main` (sincronizada con `origin/main`).
- **Commit existente (`beca83ce`):** `"estructura base del proyecto"`.
- **Archivos existentes (actualmente vacíos, 0 bytes):** `.gitignore`, `README.md`, `lib/main.dart`, `pubspec.yaml`.
- **Carpetas creadas (vacías):** `assets/`, `test/`, `lib/models/`, `lib/providers/`, `lib/screens/`, `lib/services/`, `lib/widgets/`.
- **Herramientas verificadas en el sistema:** `Flutter 3.50.2`, `Dart 3.14.2`, `git`.

> [!IMPORTANT]
> **Aclaración crítica sobre la estructura actual:**
> Aunque ya existen las carpetas `lib/*`, `test/` y `assets/`, todavía **no se ha ejecutado `flutter create`**. Por eso faltan las plataformas nativas (`android/`, `ios/`, `linux/`, `web/`), `analysis_options.yaml` y el contenido real de `pubspec.yaml` y `.gitignore`. El **Paso 1** resuelve exactamente esto sin perder tu primer commit ni tus carpetas.

> [!TIP]
> **¿Dónde guardar este `proceso.md`?**
> Mantén este archivo en la carpeta guía (`Actividad_int_1/`) y **no lo subas al repo `geo_explore`**, para que el repositorio público de entrega contenga únicamente el proyecto Flutter, su código, pruebas, capturas y el `README.md` oficial del Anexo A.

---

## 1. Mapa de archivos propuestos y relación con los requisitos (R1–R8)

```text
geo_explore/
├── android/ ... (generado por flutter create)
├── assets/
├── docs/
│   └── screenshots/              # Capturas reales para README.md y PDF (Anexos A y B)
├── lib/
│   ├── main.dart                 # Punto de entrada, MultiProvider y tema Material 3
│   ├── models/
│   │   └── country.dart          # R3: Modelo Country con fromJson, toJson y null safety
│   ├── services/
│   │   └── country_service.dart  # R2: Consumo REST Countries con http, async/await y Future
│   ├── providers/
│   │   └── favorites_provider.dart # Investigación (Provider) + R6 (shared_preferences)
│   ├── screens/                  # R1 y R8 (cada archivo < 250 líneas)
│   │   ├── explorer_screen.dart      # Pantalla 1: listado, búsqueda, carga/error/vacío
│   │   ├── country_detail_screen.dart# Pantalla 2: detalle del país recibido
│   │   └── favorites_screen.dart     # Pantalla 3: países guardados localmente
│   └── widgets/                  # R4, R5, R7, R8 (componentes reutilizables)
│       ├── country_card.dart     # Tarjeta dinámica con bandera, datos y botón favorito
│       ├── search_form.dart      # R7: Form + TextFormField con >= 2 reglas de validación
│       ├── loading_view.dart     # R5: Indicador de carga reutilizable
│       └── error_view.dart       # R5: Mensaje de error + botón Reintentar
├── test/
│   └── country_model_test.dart   # Pruebas unitarias básicas del modelo / servicio
├── analysis_options.yaml         # Reglas de lint para flutter analyze limpio (R8)
├── pubspec.yaml                  # Dependencias: http, provider, shared_preferences
└── README.md                     # Los 10 apartados obligatorios del Anexo A
```

### Matriz de cumplimiento rápido (30 puntos)

| Requisito / Criterio | Dónde se implementa | Cómo se verifica |
|---|---|---|
| **R1** Pantallas y navegación | `explorer_screen.dart`, `country_detail_screen.dart`, `favorites_screen.dart` | Navegar con `Navigator.push` pasando objeto `Country` |
| **R2** API REST | `lib/services/country_service.dart` | Petición real HTTPS a REST Countries con `http` y `async/await` |
| **R3** Modelos | `lib/models/country.dart` | `Country.fromJson()` seguro con null safety |
| **R4** Listas dinámicas | `explorer_screen.dart` y `favorites_screen.dart` (`ListView.builder`) | Tarjetas `CountryCard` generadas dinámicamente |
| **R5** Carga, error, vacío | `loading_view.dart`, `error_view.dart` y estado vacío en `explorer_screen.dart` | Mostrar spinner, mensaje de error con botón Reintentar y estado sin resultados |
| **R6** Persistencia local | `favorites_provider.dart` con `shared_preferences` | Cerrar completamente la app, reabrir y conservar favoritos |
| **R7** Formulario validado | `lib/widgets/search_form.dart` (`Form` + `TextFormField`) | Al menos 2 reglas (no vacío, mínimo 2 caracteres, solo letras/espacios) |
| **R8** Organización (<250 líneas) | Carpetas `models/`, `services/`, `providers/`, `screens/`, `widgets/` | Script verificador de líneas y `flutter analyze` con 0 advertencias |
| **Investigación aplicada** | `favorites_provider.dart` + `main.dart` (`ChangeNotifierProvider`) | Estado compartido en tiempo real entre 3 pantallas + explicación y 3+ fuentes |
| **Colaboración GitHub** | Repositorios del equipo de 3 | >=15 commits propios, 2 Issues abiertos, 2 PR enviados (>=3 commits c/u), 2 PR recibidos y revisados (>=2 comentarios útiles c/u) |

---

## 2. Plan de los 15+ commits en `geo_explore`

Ya tienes **1 commit** (`estructura base del proyecto`). Los siguientes pasos te llevarán de forma natural a **16 commits reales** usando **Conventional Commits** (`chore:`, `feat:`, `refactor:`, `fix:`, `test:`, `docs:`).

| # | Paso | Mensaje de commit sugerido |
|---|---|---|
| 1 | Ya hecho | `estructura base del proyecto` |
| 2 | Paso 1 | `chore: initialize flutter project files and gitignore` |
| 3 | Paso 2 | `chore: configure http, provider and shared_preferences dependencies` |
| 4 | Paso 3 | `feat: create Country data model with null-safe fromJson` |
| 5 | Paso 4 | `feat: implement CountryService for REST Countries API` |
| 6 | Paso 5 | `feat: add FavoritesProvider with shared_preferences persistence` |
| 7 | Paso 6 | `feat: create reusable loading, error and country card widgets` |
| 8 | Paso 7 | `feat: add validated SearchForm widget with validation rules` |
| 9 | Paso 8 | `feat: implement ExplorerScreen with dynamic country list` |
| 10 | Paso 9 | `feat: implement CountryDetailScreen and navigation from list` |
| 11 | Paso 10 | `feat: implement FavoritesScreen and integrate MultiProvider` |
| 12 | Paso 11 | `fix: refine loading, error retry and empty search states` |
| 13 | Paso 12 | `test: add unit tests for Country model parsing` |
| 14 | Paso 13 | `refactor: verify screen line limits and fix analyzer warnings` |
| 15 | Paso 14 | `docs: complete README with screenshots, research and team info` |
| 16 | Paso 15 | `docs: update final release links and AI declaration summary` |

---

## 3. Proceso paso a paso detallado

### Paso 1 — Completar la inicialización de Flutter sin romper el repositorio existente

#### Objetivo
Generar los archivos nativos de Flutter (`android/`, `ios/`, `pubspec.yaml`, `.gitignore`, `analysis_options.yaml`, `test/widget_test.dart`) dentro del repositorio `geo_explore` conservando la carpeta `.git` y tu primer commit.

#### Qué hacer punto por punto
1. Entra a la carpeta del proyecto `geo_explore`.
2. Verifica que estás en la rama `main` y sin cambios pendientes.
3. Ejecuta `flutter create . --project-name geo_explore --overwrite` para generar el esqueleto oficial de Flutter sobre el directorio actual (se usa `--overwrite` porque `pubspec.yaml` está vacío con 0 bytes y sin esa bandera `flutter create` se detiene).
4. Revisa con `git status` qué archivos creó o actualizó (especialmente `pubspec.yaml`, `.gitignore`, `lib/main.dart`, `analysis_options.yaml` y carpetas de plataforma).
5. Verifica que las carpetas vacías en `lib/` (`models/`, `services/`, `providers/`, `screens/`, `widgets/`) sigan ahí (Git no rastrea carpetas vacías hasta que tengan archivos).
6. Haz el commit de inicialización.

#### Comandos
```bash
cd "/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/geo_explore"
git status
flutter create . --project-name geo_explore --overwrite
flutter doctor
git status
git add .
git commit -m "chore: initialize flutter project files and gitignore"
```

#### Consejos y aclaraciones
- **¿`flutter create .` borra mis carpetas en `lib/`?** No. Solo escribe los archivos estándar de Flutter (`lib/main.dart`, `pubspec.yaml`, `.gitignore`, etc.). Como tus archivos estaban en 0 bytes, es perfecto que `flutter create .` los llene con la plantilla válida inicial.
- **Permiso de Internet en Android:** Revisa `android/app/src/main/AndroidManifest.xml` y asegúrate de que exista `<uses-permission android:name="android.permission.INTERNET" />` dentro de `<manifest>` (antes de `<application>`). En modo debug Flutter ya suele incluirlo en `src/debug/`, pero para el **APK release** (`flutter build apk --release`) es obligatorio que esté en `src/main/AndroidManifest.xml`; si falta, la app instalada no podrá consultar REST Countries.
- **Publicar en GitHub desde el inicio (Fase 1):** Asegúrate de que el repositorio en GitHub sea **Público**, invita a tus 2 compañeros en **Settings → Collaborators** y comparte el enlace con el docente antes de avanzar demasiado.

---

### Paso 2 — Configurar dependencias y verificar la API de países

#### Objetivo
Instalar los paquetes `http`, `provider` y `shared_preferences`, y probar desde terminal la respuesta real de la API antes de escribir código Dart.

#### Qué hacer punto por punto
1. Instala los tres paquetes oficiales mediante `flutter pub add`.
2. Revisa `pubspec.yaml` para confirmar que no hay dependencias innecesarias.
3. Prueba el endpoint real con `curl` para inspeccionar el JSON que devuelve.
4. Confirma conectividad ejecutando `flutter pub get`, `flutter analyze` y `flutter test`.
5. Registra los cambios en Git (`pubspec.yaml`, `pubspec.lock` y archivos de plugins generados).

#### Comandos
```bash
cd "/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/geo_explore"
flutter pub add http provider shared_preferences
flutter pub get
flutter analyze

# Probar el endpoint real gratuito y sin clave (APICountries, esquema REST Countries v2)
curl -sSL "https://www.apicountries.com/countries" | head -c 800
echo ""
```

#### Consejos y aclaraciones
- **Hallazgo real verificado el 2026-12-09 sobre `restcountries.com`:** Al probar `https://restcountries.com/v3.1/all` con `curl -sSL`, devuelve `"code": "countries.version_deprecated"` indicando que `/v1`–`/v4` fueron retirados y `/v5` exige cuenta y clave (`Authorization: Bearer YOUR_KEY`).
- **Solución gratuita y sin API key (acorde con la guía):** **`https://www.apicountries.com/countries`** y **`https://www.apicountries.com/name/{query}`** están activos, son gratuitos, no requieren API key y devuelven 250 países con banderas (`flags.png`), capital, región, subregión, población, idiomas y monedas. (Si prefieres usar `restcountries.com/v5` con una API key gratuita propia, también es válido, pero `apicountries.com` cumple literalmente el requisito de *"gratuitas y sin clave"*).
- **¿Por qué `http` en lugar de `dio`?** Para 2 endpoints simples (`countries` y `name/{query}`), `http` es ligero, oficial de Dart y más fácil de explicar en una defensa oral.
- **Commit (incluye los registradores de plugins generados para Linux/macOS/Windows):**
```bash
git add .
git commit -m "chore: configure http, provider and shared_preferences dependencies"
```

---

### Paso 3 — Crear el modelo de datos `Country` (Requisito R3)

#### Objetivo
Crear `lib/models/country.dart` con null safety estricto, constructor `fromJson` resiliente a campos faltantes (esquema real de `apicountries.com`) y `toJson` si se necesita serialización.

#### Qué hacer punto por punto
1. Analiza la estructura real verificada del JSON de `https://www.apicountries.com/countries`:
   - `alpha3Code` (o `cioc`): código único de 3 letras (ej. `"ECU"`), ideal como ID para favoritos.
   - `name`: string `"Ecuador"` (y `nativeName`: `"Ecuador"`).
   - `flags`: objeto `{"png": "https://flagcdn.com/w320/ec.png", "svg": "..."}` (usar `png` porque `Image.network` soporta PNG de forma nativa sin paquete SVG).
   - `capital`: string `"Quito"` (fallback `'Sin capital'` si falta).
   - `region` y `subregion`: strings (ej. `"Americas"`, `"South America"`).
   - `population`: entero (`int`).
   - `languages`: lista de objetos `[{"name": "Spanish", ...}]`.
   - `currencies`: lista de objetos `[{"code": "USD", "name": "United States dollar", "symbol": "$"}]`.
2. Crea `lib/models/country.dart` manejando todos esos casos con valores por defecto seguros (`'Sin capital'`, `'Sin región'`, `[]`, etc.) para evitar excepciones `Null check operator used on a null value`.
3. Implementa `==` y `hashCode` basados en `code` (`alpha3Code`) o utiliza `code` como clave en `FavoritesProvider`.

#### Estructura sugerida para `lib/models/country.dart`
```dart
class Country {
  final String code;
  final String name;
  final String officialName;
  final String flagUrl;
  final String capital;
  final String region;
  final String subregion;
  final int population;
  final List<String> languages;
  final List<String> currencies;

  const Country({
    required this.code,
    required this.name,
    required this.officialName,
    required this.flagUrl,
    required this.capital,
    required this.region,
    required this.subregion,
    required this.population,
    required this.languages,
    required this.currencies,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    final rawName = json['name'];
    final String parsedName;
    final String parsedOfficialName;
    if (rawName is Map<String, dynamic>) {
      parsedName = rawName['common']?.toString() ?? 'Sin nombre';
      parsedOfficialName = rawName['official']?.toString() ?? parsedName;
    } else {
      parsedName = rawName?.toString() ?? 'Sin nombre';
      parsedOfficialName = json['nativeName']?.toString() ?? parsedName;
    }

    final flagsMap = json['flags'] as Map<String, dynamic>? ?? {};

    final rawCapital = json['capital'];
    String parsedCapital = 'Sin capital';
    if (rawCapital is List && rawCapital.isNotEmpty) {
      parsedCapital = rawCapital.first.toString();
    } else if (rawCapital is String && rawCapital.trim().isNotEmpty) {
      parsedCapital = rawCapital.trim();
    }

    final rawLanguages = json['languages'];
    final List<String> parsedLanguages = [];
    if (rawLanguages is List) {
      for (final item in rawLanguages) {
        if (item is Map<String, dynamic> && item['name'] != null) {
          parsedLanguages.add(item['name'].toString());
        } else if (item != null) {
          parsedLanguages.add(item.toString());
        }
      }
    } else if (rawLanguages is Map<String, dynamic>) {
      parsedLanguages.addAll(rawLanguages.values.map((e) => e.toString()));
    }

    final rawCurrencies = json['currencies'];
    final List<String> parsedCurrencies = [];
    final Iterable<dynamic> currencyItems = rawCurrencies is List
        ? rawCurrencies
        : (rawCurrencies is Map<String, dynamic> ? rawCurrencies.values : const []);
    for (final c in currencyItems.whereType<Map<String, dynamic>>()) {
      final cname = c['name']?.toString() ?? '';
      final symbol = c['symbol']?.toString() ?? '';
      final formatted = symbol.isNotEmpty ? '$cname ($symbol)' : cname;
      if (formatted.isNotEmpty) parsedCurrencies.add(formatted);
    }

    return Country(
      code: (json['alpha3Code'] ?? json['cioc'] ?? '').toString(),
      name: parsedName,
      officialName: parsedOfficialName,
      flagUrl: flagsMap['png']?.toString() ?? '',
      capital: parsedCapital,
      region: json['region']?.toString() ?? 'Sin región',
      subregion: json['subregion']?.toString() ?? 'Sin subregión',
      population: (json['population'] as num?)?.toInt() ?? 0,
      languages: parsedLanguages,
      currencies: parsedCurrencies,
    );
  }

  Map<String, dynamic> toJson() => {
        'alpha3Code': code,
        'name': name,
        'nativeName': officialName,
        'flags': {'png': flagUrl},
        'capital': capital,
        'region': region,
        'subregion': subregion,
        'population': population,
        'languages': languages.map((l) => {'name': l}).toList(),
        'currencies': currencies.map((c) => {'name': c}).toList(),
      };
}
```

#### Consejos y aclaraciones
- Usar `(json['population'] as num?)?.toInt() ?? 0` es más seguro que `as int?` por si algún JSON devuelve un número como `double`.
- Verificar que `code` (`alpha3Code`) nunca quede vacío; si la respuesta trajera algún registro sin código, se puede filtrar en el servicio.

#### Comandos
```bash
flutter analyze lib/models/country.dart
git add lib/models/country.dart
git commit -m "feat: create Country data model with null-safe fromJson"
```

---

### Paso 4 — Implementar el servicio REST `CountryService` (Requisito R2)

#### Objetivo
Crear `lib/services/country_service.dart` para consultar la API de países de forma asíncrona (`async`/`await`, `Future`), decodificar UTF-8 correctamente y lanzar errores descriptivos ante fallos de red o HTTP.

#### Qué hacer punto por punto
1. Define la URL base: `static const String _baseUrl = 'https://www.apicountries.com';`.
2. Implementa dos métodos:
   - `Future<List<Country>> fetchAllCountries()`: llama a `$_baseUrl/countries`, ordena alfabéticamente por `name`.
   - `Future<List<Country>> searchCountries(String query)`: llama a `$_baseUrl/name/${Uri.encodeComponent(query.trim())}`.
3. Maneja respuestas HTTP:
   - `200`: decodifica con `utf8.decode(response.bodyBytes)` (clave para acentos como *México*, *Perú*, *España*) y mapea con `Country.fromJson`.
   - `404` en búsqueda: devuelve lista vacía `[]` (no es un error de red, simplemente no hubo coincidencias, útil para el estado "sin resultados" de R5).
   - Cualquier otro código o `TimeoutException` / `SocketException`: lanza una `Exception` con mensaje claro en español para mostrarla en `ErrorView`.
4. Agrega `.timeout(const Duration(seconds: 12))` para que la app no se quede cargando indefinidamente si el servidor tarda.

#### Consejos y aclaraciones
- **Decodificación UTF-8:** `jsonDecode(response.body)` en `package:http` a veces interpreta mal caracteres latinos si el header no especifica charset. Usar `jsonDecode(utf8.decode(response.bodyBytes))` evita símbolos rotos en nombres de países y capitales.
- **Inyección opcional de `http.Client`:** Recibir `CountryService({http.Client? client}) : _client = client ?? http.Client();` es una excelente práctica que además facilita pruebas unitarias o mejoras de calidad futuras.

#### Comandos
```bash
flutter analyze lib/services/country_service.dart
git add lib/services/country_service.dart
git commit -m "feat: implement CountryService for REST Countries API"
```

---

### Paso 5 — Implementar `FavoritesProvider` + Persistencia local (Investigación + R6)

#### Objetivo
Implementar la técnica de investigación (**gestión de estado con `Provider`**) combinada con la persistencia local (**`shared_preferences`**) en `lib/providers/favorites_provider.dart`.

#### Qué hacer punto por punto
1. Crea `FavoritesProvider extends ChangeNotifier`.
2. Almacena internamente `final Set<String> _favoriteCodes = {};` y una clave constante `_storageKey = 'favorite_country_codes'`.
3. Expón getters de solo lectura: `Set<String> get favoriteCodes => Set.unmodifiable(_favoriteCodes);`, `bool get isLoaded`, `int get count`.
4. Implementa `Future<void> loadFavorites()`:
   - Lee `SharedPreferences.getInstance()` y `prefs.getStringList(_storageKey)`.
   - Carga los códigos en `_favoriteCodes`, marca `_isLoaded = true` y llama a `notifyListeners()`.
5. Implementa `bool isFavorite(String code) => _favoriteCodes.contains(code);`.
6. Implementa `Future<void> toggleFavorite(String code)`:
   - Actualiza `_favoriteCodes` (agrega si no estaba, remueve si ya estaba).
   - Llama a `notifyListeners()` para respuesta instantánea en la UI.
   - Guarda la lista actualizada con `await prefs.setStringList(_storageKey, _favoriteCodes.toList())`.
   - Si ocurre un error al persistir, revierte el cambio en memoria y notifica (o registra el error), evitando inconsistencias.
7. Protege contra condiciones de carrera: si `loadFavorites()` termina después de que el usuario tocó un favorito, haz `addAll` sobre `_favoriteCodes` en lugar de sobrescribirlo con `.clear()`.

#### Consejos y aclaraciones
- **Diferencia conceptual clave (para tu defensa oral y README):**
  - `Provider` (`ChangeNotifier`) resuelve **compartir estado en memoria** entre `ExplorerScreen`, `CountryDetailScreen` y `FavoritesScreen` sin pasar callbacks ni `setState` en cascada.
  - `shared_preferences` resuelve la **persistencia en disco** para que los códigos favoritos sobrevivan al cierre total de la app.
- **¿Por qué guardar códigos (`alpha3Code`) y no objetos completos?** Es ligero, ideal para `shared_preferences` (`List<String>`), y permite reconstruir la lista de favoritos cruzando los códigos con los países ya cargados de la API. *(Opcional: si quieres que `FavoritesScreen` funcione incluso sin internet tras abrir la app, puedes almacenar una caché JSON ligera o explicar claramente en el README cómo se combinan).*

#### Comandos
```bash
flutter analyze lib/providers/favorites_provider.dart
git add lib/providers/favorites_provider.dart
git commit -m "feat: add FavoritesProvider with shared_preferences persistence"
```

---

### Paso 6 — Crear widgets reutilizables: `LoadingView`, `ErrorView` y `CountryCard` (R4, R5, R8)

#### Objetivo
Extraer los componentes visuales reutilizables en `lib/widgets/` para cumplir R4 y R5, y mantener todas las pantallas por debajo de **250 líneas** (R8).

#### Qué hacer punto por punto
1. **`lib/widgets/loading_view.dart`:**
   - Widget `StatelessWidget` con `CircularProgressIndicator` centrado y un texto opcional (ej. `"Cargando países..."`).
2. **`lib/widgets/error_view.dart`:**
   - Widget `StatelessWidget` que recibe `String message` y `VoidCallback onRetry`.
   - Muestra un ícono (`Icons.cloud_off` o `Icons.error_outline`), el mensaje de error legible y un `ElevatedButton.icon` con texto `"Reintentar"`.
3. **`lib/widgets/country_card.dart`:**
   - Widget `StatelessWidget` que recibe `Country country` y `VoidCallback onTap`.
   - Muestra dentro de un `Card`:
     - Bandera con `Image.network(country.flagUrl, ...)` con `errorBuilder` (ícono de respaldo si falla la imagen) y dimensiones fijas (`width: 64, height: 44, fit: BoxFit.cover`).
     - Nombre común en negrita, capital y región en subtítulo.
     - Botón de corazón/estrella conectado con `context.watch<FavoritesProvider>()` o `Consumer<FavoritesProvider>` que llame a `toggleFavorite(country.code)` al presionarlo.

#### Consejos y aclaraciones
- **Evita `overflow` horizontal:** Envuelve la columna de texto dentro de `Expanded` en el `Row` de `CountryCard` y usa `maxLines: 1, overflow: TextOverflow.ellipsis` en nombres largos (como *"Saint Vincent and the Grenadines"*).
- **Optimización con `Selector` o `Consumer`:** Usar `Selector<FavoritesProvider, bool>(selector: (_, p) => p.isFavorite(country.code), ...)` hace que solo se reconstruya el botón de favorito de esa tarjeta y no toda la tarjeta.

#### Comandos
```bash
flutter analyze lib/widgets/
git add lib/widgets/loading_view.dart lib/widgets/error_view.dart lib/widgets/country_card.dart
git commit -m "feat: create reusable loading, error and country card widgets"
```

---

### Paso 7 — Crear el formulario de búsqueda validado `SearchForm` (Requisito R7)

#### Objetivo
Implementar `lib/widgets/search_form.dart` usando `Form` y `TextFormField` con al menos **dos reglas de validación** reales.

#### Qué hacer punto por punto
1. Crea `SearchForm extends StatefulWidget` que reciba:
   - `ValueChanged<String> onSearch` (cuando la validación pasa).
   - `VoidCallback onClear` (para limpiar filtro y volver a mostrar todos los países).
2. Usa `GlobalKey<FormState> _formKey` y `TextEditingController _controller`.
3. Define **3 reglas claras de validación** en `validator` (cumple holgadamente el mínimo de 2):
   - **Regla 1 (No vacío):** Si `value == null || value.trim().isEmpty`, retornar `'Ingresa el nombre de un país'`.
   - **Regla 2 (Longitud mínima):** Si `value.trim().length < 2`, retornar `'Escribe al menos 2 caracteres'`.
   - **Regla 3 (Formato válido):** Validar con expresión regular `RegExp(r"^[a-zA-ZÀ-ÿ\s\-']+$")` que no contenga números ni símbolos inválidos (`'Solo se permiten letras y espacios'`).
4. Incluye un botón `"Buscar"` (que ejecute `_formKey.currentState!.validate()`) y un botón `"Limpiar"` (`IconButton(icon: Icon(Icons.clear))`) cuando haya texto.
5. Configura `textInputAction: TextInputAction.search` y `onFieldSubmitted: (_) => _submit()` para que el teclado del móvil también dispare la búsqueda validada.

#### Consejos y aclaraciones
- **¿Por qué un botón "Buscar" además de `onFieldSubmitted`?** Para R7 el docente y las capturas necesitan ver claramente el comportamiento del `Form` + `TextFormField` mostrando los mensajes de error rojos debajo del campo cuando el usuario envía texto vacío o de 1 carácter.
- **No olvides `dispose()`:** Libera `_controller.dispose()` dentro del `State`.

#### Comandos
```bash
flutter analyze lib/widgets/search_form.dart
git add lib/widgets/search_form.dart
git commit -m "feat: add validated SearchForm widget with validation rules"
```

---

### Paso 8 — Implementar la pantalla principal `ExplorerScreen` (R1, R4, R5, R8)

#### Objetivo
Construir `lib/screens/explorer_screen.dart` manteniendo el archivo **por debajo de 250 líneas** (idealmente entre 130 y 180 líneas gracias a los widgets extraídos).

#### Qué hacer punto por punto
1. Usa un `StatefulWidget` con estado explícito para evitar llamadas repetidas a la API:
   - `List<Country> _countries = [];`
   - `bool _isLoading = true;`
   - `String? _errorMessage;`
   - `String _activeQuery = '';`
2. En `initState()` ejecuta `_loadCountries()`.
3. Implementa `_loadCountries({String? query})`:
   - Pone `_isLoading = true`, `_errorMessage = null`.
   - Llama a `CountryService().fetchAllCountries()` o `searchCountries(query)`.
   - Captura errores en `try/catch` guardando un mensaje claro en `_errorMessage`.
   - Verifica `if (!mounted) return;` antes de llamar a `setState()`.
4. En el `AppBar`:
   - Título `"GeoExplore"`.
   - Botón de navegación hacia `FavoritesScreen` con un badge o contador tomado de `FavoritesProvider`.
5. En el cuerpo (`Column`):
   - `SearchForm(onSearch: (q) => _loadCountries(query: q), onClear: () => _loadCountries())`.
   - `Expanded(child: _buildBody())`:
     - Si `_isLoading` → `LoadingView()`.
     - Si `_errorMessage != null` → `ErrorView(message: _errorMessage!, onRetry: ...)`.
     - Si `_countries.isEmpty` → vista de estado vacío con botón `"Ver todos"`.
     - En caso normal → `RefreshIndicator` + `ListView.builder` renderizando `CountryCard`.

#### Consejos y aclaraciones
- **¡Error clásico con `FutureBuilder`!** Si creas el `Future` directamente dentro de `build()`, cada vez que escribes o cambia un favorito se vuelve a disparar la petición HTTP. Usar `_loadCountries()` en `initState` o guardar el `Future` en una variable de estado evita llamadas infinitas a REST Countries.
- **Límite de 250 líneas:** Verifica el conteo de líneas al terminar este archivo. Si pasa de 200 líneas, extrae el estado vacío a `empty_view.dart`.

#### Comandos
```bash
wc -l lib/screens/explorer_screen.dart
flutter analyze lib/screens/explorer_screen.dart
git add lib/screens/explorer_screen.dart
git commit -m "feat: implement ExplorerScreen with dynamic country list"
```

---

### Paso 9 — Implementar `CountryDetailScreen` y navegación con paso de datos (R1)

#### Objetivo
Crear `lib/screens/country_detail_screen.dart` que reciba el objeto `Country` desde `ExplorerScreen` (o `FavoritesScreen`) y muestre la información ampliada + acción de favorito sincronizada con `Provider`.

#### Qué hacer punto por punto
1. Define `class CountryDetailScreen extends StatelessWidget` con `final Country country;`.
2. En `ExplorerScreen` (y luego en `FavoritesScreen`), conecta el `onTap` de `CountryCard` con:
   ```dart
   Navigator.push(
     context,
     MaterialPageRoute(
       builder: (_) => CountryDetailScreen(country: country),
     ),
   );
   ```
3. Muestra en el detalle:
   - Bandera grande arriba (con borde redondeado y `errorBuilder`).
   - Nombre común y nombre oficial.
   - Botón de favorito en el `AppBar` conectado a `FavoritesProvider` (`isFavorite` / `toggleFavorite`).
   - Tarjetas o filas informativas (`ListTile` o widget auxiliar `_InfoRow` privado en el mismo archivo si es corto):
     - Código (`alpha3Code`)
     - Capital
     - Región y subregión
     - Población formateada (ej. con separadores de miles)
     - Idiomas (`languages.join(', ')`)
     - Monedas (`currencies.join(', ')`)
4. Verifica que al marcar/desmarcar favorito en el detalle y volver atrás, `ExplorerScreen` refleja el cambio automáticamente sin recargar ni usar `setState` manual (evidencia clave de `Provider`).

#### Consejos y aclaraciones
- **Formateo de población sin paquetes extra:** Puedes escribir un helper simple de 6 líneas para poner comas/puntos cada 3 dígitos (o usar `intl` si decides agregarlo, aunque con un helper propio evitas otra dependencia).

#### Comandos
```bash
wc -l lib/screens/country_detail_screen.dart
flutter analyze
git add lib/screens/country_detail_screen.dart lib/screens/explorer_screen.dart
git commit -m "feat: implement CountryDetailScreen and navigation from list"
```

---

### Paso 10 — Implementar `FavoritesScreen` e integrar `MultiProvider` en `main.dart` (R1, R6, Investigación)

#### Objetivo
Completar la tercera pantalla obligatoria (`lib/screens/favorites_screen.dart`) y configurar `lib/main.dart` con `MultiProvider` (cargando los favoritos al iniciar la app).

#### Qué hacer punto por punto
1. Crea `lib/screens/favorites_screen.dart`:
   - Puede recibir `List<Country> allCountries` desde `ExplorerScreen`, o bien cargar los países si entra directo, y filtrar aquellos cuyo `country.code` esté en `favoritesProvider.favoriteCodes`.
   - Muestra estado vacío claro cuando no hay favoritos (ej. `"Aún no tienes países favoritos. Marca el corazón en cualquier país para guardarlo."`).
   - Usa `ListView.builder` con `CountryCard` y navegación hacia `CountryDetailScreen`.
   - Si el usuario quita un país de favoritos dentro de `FavoritesScreen`, la lista se actualiza al instante gracias a `context.watch<FavoritesProvider>()`.
2. Configura `lib/main.dart`:
   - Envuelve `MaterialApp` en `MultiProvider`:
     ```dart
     ChangeNotifierProvider(
       create: (_) => FavoritesProvider()..loadFavorites(),
     ),
     ```
   - Configura un `ThemeData` limpio con Material 3 (`useMaterial3: true`, `colorSchemeSeed: Colors.teal` o `Colors.indigo`).
   - Define `home: const ExplorerScreen()`.

#### Consejos y aclaraciones
- **Prueba de persistencia real (R6):**
  1. Abre la app (`flutter run`).
  2. Marca 2 o 3 países como favoritos.
  3. Abre `FavoritesScreen` y verifica que aparecen.
  4. **Cierra completamente la app** (no solo Hot Reload/Hot Restart; detenla con `q` o ciérrala desde el multitarea del emulador/teléfono) y vuelve a abrirla.
  5. Comprueba que los favoritos siguen marcados. ¡Toma captura de esto para el README y el PDF!

#### Comandos
```bash
wc -l lib/screens/favorites_screen.dart
flutter analyze
git add lib/screens/favorites_screen.dart lib/main.dart
git commit -m "feat: implement FavoritesScreen and integrate MultiProvider"
```

---

### Paso 11 — Afinar estados de carga, error, sin internet y reintento (R5)

#### Objetivo
Probar manualmente todos los escenarios límite en la app ejecutándose y corregir cualquier fallo de UX o manejo de excepciones.

#### Qué hacer punto por punto
1. **Prueba sin conexión:** Activa el modo avión en el emulador o dispositivo físico (o desconecta la red) y abre la app o pulsa buscar.
   - Verifica que **no se cae** (no aparece pantalla roja de error de Flutter).
   - Verifica que muestra `ErrorView` con mensaje comprensible y botón `"Reintentar"`.
2. **Prueba de recuperación:** Reactiva el internet y pulsa `"Reintentar"`.
   - Verifica que muestra `LoadingView` y luego carga correctamente la lista de países.
3. **Prueba de búsqueda sin resultados:** Busca `"zzzzz"`.
   - Verifica que la app no se rompe y muestra el mensaje de `"No se encontraron países para 'zzzzz'"` con un botón para limpiar/volver al listado completo.
4. **Prueba de formulario inválido:** Pulsa `"Buscar"` con el campo vacío, con 1 letra (`"a"`) y con números (`"123"`).
   - Verifica los mensajes de validación en pantalla.
5. Si detectaste mejoras de textos, manejo de `SocketException` / `TimeoutException` o `ScaffoldMessenger` para feedback al agregar/quitar favoritos, aplícalas ahora.

#### Comandos
```bash
flutter run
# (Realizar las 5 pruebas en el dispositivo/emulador y tomar capturas de cada estado)
git add .
git commit -m "fix: refine loading, error retry and empty search states"
```

---

### Paso 12 — Agregar pruebas unitarias básicas (`test/`)

#### Objetivo
Verificar el parseo del modelo `Country` (incluyendo nulos o campos faltantes) y comprobar que `flutter test` pasa realmente antes de documentarlo en el README.

#### Qué hacer punto por punto
1. Reemplaza el `test/widget_test.dart` generado por defecto (que suele probar el contador viejo y fallará si `MyApp` ya no existe) o actualízalo para que monte la app real.
2. Crea `test/country_model_test.dart` con casos reales:
   - Parseo completo de un JSON válido de REST Countries.
   - Parseo seguro cuando `capital`, `languages` o `currencies` vienen vacíos o nulos.
   - Conversión `toJson()`.
3. Ejecuta `flutter test` y verifica que **todas** las pruebas pasan.

#### Comandos
```bash
flutter test
git add test/
git commit -m "test: add unit tests for Country model parsing"
```

#### Consejos y aclaraciones
- **Regla de honestidad técnica:** En el README, solo debes reportar `flutter test` como superado si realmente ejecutaste las pruebas tras tu último cambio y pasaron todas. Eliminar o corregir el `widget_test.dart` por defecto evita que `flutter test` falle al docente cuando clone tu repo.

---

### Paso 13 — Auditoría técnica de calidad (R8) y script de verificación

#### Objetivo
Verificar automáticamente que ninguna pantalla supera las 250 líneas, que `flutter analyze` no tiene advertencias ni errores y que `flutter test` pasa al 100%.

#### Script verificador recomendado
Puedes ejecutar este comando (o guardarlo temporalmente fuera del repo, en `Actividad_int_1/check_geo_explore.sh`) para auditar `geo_explore` antes de cualquier entrega o PR:

```bash
#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/geo_explore"
cd "$REPO_DIR"

echo "=== 1. Verificando límite de 250 líneas en lib/screens/ ==="
FAIL=0
for f in lib/screens/*.dart; do
  LINES=$(wc -l < "$f")
  echo "  $f -> $LINES líneas"
  if [ "$LINES" -ge 250 ]; then
    echo "  [ERROR] $f supera o iguala 250 líneas ($LINES)"
    FAIL=1
  fi
done

echo "=== 2. Ejecutando flutter analyze ==="
flutter analyze

echo "=== 3. Ejecutando flutter test ==="
flutter test

echo "=== 4. Contando commits en main ==="
COMMIT_COUNT=$(git rev-list --count HEAD)
echo "  Total commits actuales: $COMMIT_COUNT (mínimo requerido: 15)"

if [ "$FAIL" -ne 0 ]; then
  exit 1
fi
echo "Auditoría superada correctamente."
```

#### Comandos
```bash
# Ejecutar correcciones si flutter analyze reporta warnings (imports sin usar, const, etc.)
flutter analyze
flutter test
git add -A
git commit -m "refactor: verify screen line limits and fix analyzer warnings"
```

---

### Paso 14 — Fase de colaboración en GitHub (2 PR enviados + 2 PR recibidos)

> [!IMPORTANT]
> **Este paso equivale a 8 de los 30 puntos.** Asegúrate de seguir cada regla del flujo Git exactamente como pide la rúbrica.

#### Reglas de rotación del equipo de 3 estudiantes
- Supongamos que tú eres **Estudiante A**, y tus compañeros son **B** y **C**:
  - Tú haces **1 mejora funcional** en el repositorio de **B** (con >= 3 commits).
  - Tú haces **1 mejora de calidad** en el repositorio de **C** (con >= 3 commits).
  - En tu repositorio `geo_explore`, recibirás **1 PR funcional** de **C** y **1 PR de calidad** de **B**.

#### Flujo exacto para CADA aporte que envíes a un compañero (repetir 2 veces: repo B y repo C)
1. **Abrir un Issue** en GitHub en el repositorio del compañero explicando qué mejora vas a hacer (toma captura del Issue creado).
2. **Clonar el repositorio del compañero** en una carpeta separada (fuera de `geo_explore`), por ejemplo en `~/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/colaboracion/`:
   ```bash
   mkdir -p "/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/colaboracion"
   cd "/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/colaboracion"
   git clone https://github.com/COMPANERO/REPO_COMPANERO.git
   cd REPO_COMPANERO
   flutter pub get
   ```
3. **Crear rama** siguiendo la convención obligatoria (`feature/<usuario>-<mejora>` o `fix/<usuario>-<mejora>`):
   ```bash
   git checkout -b feature/JoseChiribogaMite-filtro-region
   ```
4. **Implementar la mejora en al menos 3 commits progresivos reales** (nunca todo en 1 solo commit ni push directo a `main`):
   - Commit 1: `feat: add region filter state and options` (o `refactor: ...`)
   - Commit 2: `feat: integrate region chips into explorer screen`
   - Commit 3: `test: verify analyzer and widget behavior for region filter`
5. **Subir la rama** al repositorio del compañero:
   ```bash
   git push -u origin feature/JoseChiribogaMite-filtro-region
   ```
6. **Abrir el Pull Request** en GitHub hacia `main` del compañero incluyendo:
   - Descripción clara del cambio.
   - Capturas **antes y después**.
   - Texto `Closes #<numero_del_issue>` para vincular el Issue.
7. **Esperar revisión:** Si el dueño pide cambios, haz los commits adicionales en esa misma rama y haz `git push`. **Nunca hagas merge de tu propio PR.**

#### Flujo exacto para los 2 PR que RECIBES en `geo_explore`
1. Revisa los archivos modificados en GitHub (`Files changed`), prueba la rama localmente si es necesario:
   ```bash
   git fetch origin
   git checkout <nombre-rama-del-companero>
   flutter pub get && flutter run
   ```
2. Deja **al menos 2 comentarios de revisión útiles y propios** (NO generados por IA) en el código del PR (por ejemplo: sugerir `const`, manejo de nulos, o extraer un widget).
3. Cuando el compañero atienda las observaciones (o si todo está bien tras los comentarios), aprueba y haz **Merge pull request** tú mismo (como dueño de `geo_explore`).
4. Verifica que el Issue vinculado se cerró y actualiza tu `main` local:
   ```bash
   git checkout main
   git pull origin main
   ```

#### Ideas concretas si te toca proponer mejoras a tus compañeros
- **Mejora funcional:** filtro por categoría/región con `ChoiceChip`, botón "Compartir" o copiar resumen al portapapeles, `RefreshIndicator` (pull-to-refresh), ordenamiento (A–Z / mayor población).
- **Mejora de calidad:** extraer widget repetido, corregir warnings de `flutter analyze`, agregar pruebas unitarias al modelo `fromJson`, mejorar accesibilidad (`Semantics`, tooltips, contrastes) o mejorar mensajes de error de red.

---

### Paso 15 — Documentación final: Capturas, APK / Video, `README.md` y PDF de evidencias

#### 1. Capturas de pantalla (`docs/screenshots/`)
Ejecuta la app ya fusionada (`main` actualizado tras los 2 merges) y guarda en `docs/screenshots/` las capturas reales:
- `explorador.png` (listado cargado desde la API)
- `busqueda.png` (formulario con regla de validación activa y búsqueda exitosa)
- `detalle.png` (detalle del país)
- `favoritos.png` (lista de favoritos)
- `cargando.png` (indicador de carga)
- `error.png` (pantalla sin conexión con botón Reintentar)
- `persistencia.png` (favoritos conservados tras cerrar y reabrir la app)

#### 2. Generar APK y subir a GitHub Releases (o grabar video de 2–3 min)
```bash
cd "/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/geo_explore"
flutter clean
flutter pub get
flutter build apk --release
```
- El archivo generado estará en: `build/app/outputs/flutter-apk/app-release.apk`.
- En GitHub: ve a **Releases → Draft a new release**, crea el tag `v1.0.0`, adjunta `app-release.apk` y publica el Release (copia su URL para el `README.md` y el PDF).
- *(Alternativa o complemento)*: grabar un video de 2 a 3 minutos mostrando todas las pantallas, búsqueda validada, carga, error sin red con reintento y persistencia tras cerrar/reabrir la app.

#### 3. Completar `README.md` en la raíz de `geo_explore` (Anexo A)
Verifica que `README.md` incluya los **10 apartados obligatorios**:
1. Nombre y descripción breve de la app.
2. Datos del autor (Josue Chiriboga, usuario `@JoseChiribogaMite`, asignatura, docente Gregorio Cruz y los 2 colaboradores).
3. Capturas de las pantallas principales (enlazadas desde `docs/screenshots/`).
4. Funcionalidades implementadas.
5. Tecnologías y paquetes utilizados (con las versiones reales de `pubspec.yaml` / `pubspec.lock`).
6. Instrucciones para clonar y ejecutar (`git clone`, `flutter pub get`, `flutter run`, `flutter analyze`, `flutter test`).
7. **Investigación aplicada (Provider):** problema que resuelve, instalación/configuración, fragmento de código clave explicado, dificultades encontradas y **al menos 3 fuentes consultadas** (ej. `pub.dev/packages/provider`, `docs.flutter.dev/data-and-backend/state-mgmt`, `pub.dev/packages/shared_preferences`, `restcountries.com`).
8. **Colaboración:** tabla de rotación, PR recibidos con sus autores y enlaces.
9. **Uso de IA:** resumen veraz de la declaración.
10. **Enlaces:** URL del APK en Releases y/o video demo.

Commits finales en `geo_explore`:
```bash
git add docs/screenshots/ README.md
git commit -m "docs: complete README with screenshots, research and team info"
# Tras publicar el Release del APK:
git add README.md
git commit -m "docs: update final release links and AI declaration summary"
git push origin main
```

#### 4. Elaborar el Informe PDF individual (`AI_Chiriboga_Josue.pdf`) — Anexo B
Debe tener **entre 8 y 15 páginas** y subirse al aula virtual. Verifica cada punto:
- Todas las capturas con **pie de figura explicativo** y que en las capturas de GitHub se vean **tu usuario de GitHub y la fecha**.
- Secciones obligatorias:
  1. Portada (logo Ecotec, asignatura, "Actividad Integradora", nombre del estudiante, docente Gregorio Cruz, fecha).
  2. Datos del equipo (nombres, usuarios GitHub, URLs de repositorios y tabla de rotación).
  3. Descripción de GeoExplore, API REST Countries y tema investigado (`Provider`).
  4. Evidencia de funcionamiento (pantallas, carga, error y persistencia tras reiniciar).
  5. Evidencia de colaboración en tu repo propio (`Settings → Collaborators`, los 2 PR recibidos con tus 2+ comentarios de revisión y el merge, `Insights → Contributors` e `Insights → Network`).
  6. Evidencia de aportes en repos ajenos (los 2 Issues, los 2 PR enviados con archivos cambiados, capturas antes/después y estado `Merged`).
  7. Historial de commits (`git log --oneline --graph` o vista de commits en GitHub mostrando >= 15 commits propios).
  8. Investigación: resumen, fragmento de código clave explicado y **fuentes en formato APA**.
  9. Conflictos o dificultades: documentar cómo resolviste un conflicto de merge real (o cómo configuraste protección de `main` / problema técnico real), solución y aprendizaje.
  10. Reflexión, conclusiones y autoevaluación con la rúbrica de 30 puntos.
  11. Enlaces finales (repo, APK/video, PR enviados) y **Declaración de uso de Inteligencia Artificial firmada como última página**.

> [!CAUTION]
> **Recordatorio final antes de entregar:**
> - **No hagas commits en `main` después de la fecha/hora límite de entrega**, porque el docente revisa directamente el historial de fechas en GitHub.
> - **Lee y entiende cada línea de código** de `geo_explore` para poder explicarla si el docente pregunta en clase o en revisión.
