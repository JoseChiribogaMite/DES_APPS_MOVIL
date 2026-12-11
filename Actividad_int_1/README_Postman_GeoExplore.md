# GeoExplore — Guía de configuración de Postman

## Objetivo

Configurar Postman para probar la API de países **APICountries** antes de
integrar las consultas en Flutter. GeoExplore necesita nombre, código,
bandera, capital, región, subregión, población, idiomas y monedas.

> **Nota (2026-12-09):** REST Countries `v3.1` fue retirada
> (`countries.version_deprecated`). Se adopta **APICountries**
> (`https://www.apicountries.com`), que sirve el dataset de
> `countries.dev`, es gratuita y **no requiere API key**.

## 1. Datos de la API

-   URL base: `https://www.apicountries.com`
-   Método: `GET`
-   Autenticación: `No Auth`
-   Formato: JSON
-   Header recomendado: `Accept: application/json`
-   Parámetro `fields`: **no aplica** — devuelve el objeto completo de
    cada país.

## 2. Endpoints

| Endpoint | Uso | Respuesta |
|---|---|---|
| `GET /countries` | Listar todos los países | Array JSON (250 países) |
| `GET /name/{query}` | Buscar por nombre | Array JSON (o `404` si no hay coincidencia) |
| `GET /alpha/{code}` | Buscar por código (3 letras) | Objeto JSON único (o `404`) |

> **Nota:** `/alpha/{code}` devuelve un **objeto único**, mientras que
> `/countries` y `/name/{query}` devuelven **arrays**. GeoExplore usa los
> dos primeros (`/countries` y `/name/{query}`) para mantener un tipo de
> retorno uniforme (`List<Country>`).

## 3. Crear el entorno

1.  Abre Postman.
2.  En **Environments**, crea `GeoExplore - Desarrollo`.
3.  Agrega esta variable y guarda:

| Variable | Valor |
|---|---|
| `base_url` | `https://www.apicountries.com` |

4.  Selecciona `GeoExplore - Desarrollo` en el selector de entorno.

## 4. Crear la colección

1.  Ve a **Collections → New collection**.
2.  Nómbrala `GeoExplore API`.
3.  Configura Authorization como `No Auth`.
4.  Agrega el header `Accept: application/json`.
5.  Crea estas carpetas:

```text
GeoExplore API
├── Countries
│   ├── Listar todos los países
│   ├── Buscar país por nombre
│   └── Buscar país por código
└── Opcionales
    └── País por código de moneda (no nativo; ver nota)
```

> **Nota:** APICountries no expone endpoints `/region`, `/currency` ni
> `/lang` en la versión gratuita. Esos filtros se implementan en Flutter a
> partir de `/countries`.

## 5. Crear las solicitudes GET

En cada caso, selecciona el método `GET`, pega la URL, guarda y pulsa
**Send**.

### 5.1 Listar todos los países

-   Carpeta: `Countries`
-   Nombre: `Listar todos los países`
-   URL:

```text
{{base_url}}/countries
```

Esperado: HTTP `200 OK` y una lista JSON de países.

### 5.2 Buscar país por nombre

-   Nombre: `Buscar país por nombre`
-   URL:

```text
{{base_url}}/name/ecuador
```

Esperado: HTTP `200 OK` y un array que incluya Ecuador. Prueba también
`peru`, `mexico`, `colombia` y `spain`.

### 5.3 Buscar país por código

-   Nombre: `Buscar país por código`
-   URL:

```text
{{base_url}}/alpha/ECU
```

Esperado: HTTP `200 OK` y un objeto; `alpha3Code` debe ser `ECU`. Prueba
`US`, `BR`, `ES` o `JP`.

## 6. Agregar pruebas automáticas

En la solicitud, abre **Scripts → Post-response** y agrega este código
para la solicitud de listado:

```javascript
pm.test("La respuesta HTTP es 200", function () {
    pm.response.to.have.status(200);
});

pm.test("La respuesta es JSON", function () {
    pm.response.to.be.json;
});

pm.test("La respuesta es una lista no vacía", function () {
    const data = pm.response.json();
    pm.expect(data).to.be.an("array");
    pm.expect(data.length).to.be.above(0);
});

pm.test("El primer país contiene los campos principales", function () {
    const country = pm.response.json()[0];
    pm.expect(country).to.have.property("name");
    pm.expect(country).to.have.property("alpha3Code");
    pm.expect(country).to.have.property("flags");
    pm.expect(country).to.have.property("population");
});
```

Para la búsqueda de Ecuador, utiliza:

```javascript
pm.test("La búsqueda encontró Ecuador", function () {
    pm.response.to.have.status(200);
    const countries = pm.response.json();
    const ecuador = countries.find(c => c.alpha3Code === "ECU");
    pm.expect(ecuador).to.exist;
    pm.expect(ecuador.name).to.eql("Ecuador");
});
```

Pulsa **Send** y revisa **Test Results**. Las pruebas deben aparecer
aprobadas. Si fallan, revisa primero el código HTTP y el JSON recibido.

## 7. Entender el JSON

Ejemplo real (abreviado) de `GET /name/ecuador`:

```json
{
  "name": "Ecuador",
  "nativeName": "Ecuador",
  "alpha2Code": "EC",
  "alpha3Code": "ECU",
  "flags": {
    "png": "https://flagcdn.com/w320/ec.png",
    "svg": "https://flagcdn.com/ec.svg"
  },
  "capital": "Quito",
  "region": "Americas",
  "subregion": "South America",
  "population": 17643060,
  "languages": [
    { "name": "Spanish", "iso639_1": "es", "iso639_2": "spa", "nativeName": "Español" }
  ],
  "currencies": [
    { "code": "USD", "name": "United States dollar", "symbol": "$" }
  ]
}
```

Observa que:

-   `name` y `nativeName` son **strings** (no objetos).
-   `capital` es un **string** (no una lista).
-   `languages` y `currencies` son **listas de objetos**.
-   `population` es numérico.
-   `alpha3Code` es el código de tres letras (ID para favoritos).
-   `flags.png` es la bandera PNG (compatible con `Image.network`).

No todos los países tienen todos los datos. El modelo Dart debe manejar
campos ausentes o nulos sin provocar errores.

## 8. Comprobar casos especiales

| Caso | URL o acción | Resultado a revisar |
|---|---|---|
| País existente | `/name/ecuador` | `200`, array con Ecuador |
| Código existente | `/alpha/ECU` | `200`, objeto |
| País inexistente | `/name/zzzz` | `404`, body `Country not found` (texto plano) |

Un `404` en una búsqueda sin coincidencias no implica que la API esté
caída. En GeoExplore se trata como lista vacía y se muestra "No se
encontraron países".

> **Atención al `404`:** APICountries responde `404` con
> `content-type: text/plain`, no JSON. En `CountryService` se debe
> comprobar el código HTTP **antes** de `jsonDecode` para no lanzar una
> excepción de parseo.

## 9. Relación entre Postman y Flutter

| Postman | Flutter |
|---|---|
| `base_url` | Constante `baseUrl` |
| `GET /countries` | `fetchAllCountries()` |
| `GET /name/{query}` | `searchCountries(query)` |
| Respuesta JSON | `Country.fromJson()` |
| Código HTTP / error | Manejo de excepciones en `CountryService` |

Ejemplo orientativo:

```dart
const String baseUrl = 'https://www.apicountries.com';

// Listar todos
final uriAll = Uri.parse('$baseUrl/countries');

// Buscar por nombre
final encodedName = Uri.encodeComponent(query.trim());
final uriSearch = Uri.parse('$baseUrl/name/$encodedName');
```

En el servicio Flutter utiliza `package:http`, `async/await`, `Future`,
decodificación UTF-8 (`utf8.decode(response.bodyBytes)`) y manejo de
códigos HTTP, tiempos de espera y errores de conexión.

## 10. Exportar y respaldar la colección

1.  Guarda todas las solicitudes en `GeoExplore API`.
2.  En el menú de la colección, selecciona **Export**.
3.  Guarda el JSON, por ejemplo en
    `docs/postman/GeoExplore_API.postman_collection.json`.
4.  Si exportas el entorno, revisa el archivo antes de compartirlo.
5.  No publiques tokens, contraseñas ni secretos en GitHub.

## 11. Capturas recomendadas

Guarda evidencias reales en `docs/screenshots/postman/`:

-   `postman_entorno.png`: variables del entorno.
-   `postman_coleccion.png`: carpetas y solicitudes.
-   `postman_all_countries.png`: listado con respuesta 200.
-   `postman_ecuador.png`: búsqueda por nombre.
-   `postman_alpha_ecu.png`: búsqueda por código.
-   `postman_tests.png`: pruebas aprobadas.

## 12. Lista de verificación

-   [ ] Entorno `GeoExplore - Desarrollo` creado.
-   [ ] `base_url` configurada.
-   [ ] Colección `GeoExplore API` creada.
-   [ ] Listado de países ejecutado.
-   [ ] Búsqueda por nombre ejecutada.
-   [ ] Búsqueda por código ejecutada.
-   [ ] Pruebas automáticas aprobadas.
-   [ ] JSON revisado.
-   [ ] Capturas guardadas.
-   [ ] Colección exportada.

## Referencias

-   APICountries: https://www.apicountries.com/
-   Countries.dev (dataset subyacente): https://countries.dev/
-   Paquete HTTP para Dart: https://pub.dev/packages/http
-   Flutter — datos y backend:
    https://docs.flutter.dev/data-and-backend
-   Postman Learning Center: https://learning.postman.com/docs/

**Resultado esperado:** una colección de Postman organizada y probada
que permita validar las consultas antes de desarrollar `CountryService`
y `Country` en GeoExplore.
