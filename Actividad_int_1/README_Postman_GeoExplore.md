# GeoExplore --- Guía de configuración de Postman

## Objetivo

Configurar Postman para probar REST Countries v3.1 antes de integrar las
consultas en Flutter. GeoExplore necesita nombre, código, bandera,
capital, región, subregión, población, idiomas y monedas.

## 1. Datos de la API

-   URL base: `https://restcountries.com/v3.1`
-   Método: `GET`
-   Autenticación: `No Auth`
-   Formato: JSON
-   Header recomendado: `Accept: application/json`

**Importante:** para `/all`, REST Countries v3.1 requiere el parámetro
`fields`. Este proyecto solicita nueve campos, dentro del máximo de diez
indicado en el plan técnico.

## 2. Crear el entorno

1.  Abre Postman.
2.  En **Environments**, crea `GeoExplore - Desarrollo`.
3.  Agrega estas variables y guarda:

  ----------------------------------------------------------------------------------------------------------------
  Variable                            Valor
  ----------------------------------- ----------------------------------------------------------------------------
  `base_url`                          `https://restcountries.com/v3.1`

  `fields`                            `name,cca3,flags,capital,region,subregion,population,languages,currencies`
  ----------------------------------------------------------------------------------------------------------------

4.  Selecciona `GeoExplore - Desarrollo` en el selector de entorno.

## 3. Crear la colección

1.  Ve a **Collections → New collection**.
2.  Nómbrala `GeoExplore API`.
3.  Configura Authorization como `No Auth`.
4.  Agrega el header `Accept: application/json`.
5.  Crea estas carpetas:

``` text
GeoExplore API
├── Countries
│   ├── Listar todos los países
│   ├── Buscar país por nombre
│   └── Buscar país por código
├── Regions
│   └── Países por región
└── Opcionales
    ├── Países por moneda
    └── Países por idioma
```

## 4. Crear las solicitudes GET

En cada caso, selecciona el método `GET`, pega la URL, guarda y pulsa
**Send**.

### 4.1 Listar todos los países

-   Carpeta: `Countries`
-   Nombre: `Listar todos los países`
-   URL:

``` text
{{base_url}}/all?fields={{fields}}
```

Esperado: HTTP `200 OK` y una lista JSON de países.

### 4.2 Buscar país por nombre

-   Nombre: `Buscar país por nombre`
-   URL:

``` text
{{base_url}}/name/ecuador?fields={{fields}}
```

Esperado: HTTP `200 OK` y un array que incluya Ecuador. Prueba también
`peru`, `mexico`, `colombia` y `spain`.

### 4.3 Buscar país por código

-   Nombre: `Buscar país por código`
-   URL:

``` text
{{base_url}}/alpha/EC?fields={{fields}}
```

Esperado: HTTP `200 OK`; para Ecuador, `cca3` debe ser `ECU`. Prueba
`US`, `BR`, `ES` o `JP`.

### 4.4 Consultar países por región

-   Nombre: `Países por región`
-   URL:

``` text
{{base_url}}/region/americas?fields={{fields}}
```

Puedes probar `europe`, `asia`, `africa` u `oceania`.

### 4.5 Consultas opcionales

Por moneda:

``` text
{{base_url}}/currency/usd?fields={{fields}}
```

Por idioma:

``` text
{{base_url}}/lang/spanish?fields={{fields}}
```

Estas consultas son complementarias; no son necesarias para la primera
versión de GeoExplore.

## 5. Agregar pruebas automáticas

En la solicitud, abre **Scripts → Post-response** (el nombre puede
variar según la versión de Postman) y agrega este código para la
solicitud de listado:

``` javascript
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
    pm.expect(country).to.have.property("cca3");
    pm.expect(country).to.have.property("flags");
    pm.expect(country).to.have.property("population");
});
```

Para la búsqueda de Ecuador, utiliza:

``` javascript
pm.test("La búsqueda encontró Ecuador", function () {
    pm.response.to.have.status(200);
    const countries = pm.response.json();
    const ecuador = countries.find(country => country.cca3 === "ECU");
    pm.expect(ecuador).to.exist;
    pm.expect(ecuador.name.common).to.eql("Ecuador");
});
```

Pulsa **Send** y revisa **Test Results**. Las pruebas deben aparecer
aprobadas. Si fallan, revisa primero el código HTTP y el JSON recibido.

## 6. Entender el JSON

Ejemplo ilustrativo y abreviado:

``` json
[
  {
    "name": {
      "common": "Ecuador",
      "official": "Republic of Ecuador"
    },
    "cca3": "ECU",
    "flags": {
      "png": "https://flagcdn.com/w320/ec.png"
    },
    "capital": ["Quito"],
    "region": "Americas",
    "subregion": "South America",
    "population": 16938986,
    "languages": {
      "spa": "Spanish"
    },
    "currencies": {
      "USD": {
        "name": "United States dollar",
        "symbol": "$"
      }
    }
  }
]
```

Los valores son ilustrativos: utiliza la respuesta real de Postman.
Observa que: - `name` y `flags` son objetos. - `capital` es una lista y
puede estar vacía. - `languages` y `currencies` son mapas. -
`population` es numérico. - `cca3` es el código de tres letras.

No todos los países tienen todos los datos. El modelo Dart debe manejar
campos ausentes o nulos sin provocar errores.

## 7. Comprobar casos especiales

  --------------------------------------------------------------------------------------
  Caso                    URL o acción                           Resultado que debes
                                                                 revisar
  ----------------------- -------------------------------------- -----------------------
  País existente          `/name/ecuador?fields={{fields}}`      `200`

  Código existente        `/alpha/EC?fields={{fields}}`          `200`

  País inexistente        `/name/zzzzzz?fields={{fields}}`       Normalmente `404`

  Región                  `/region/americas?fields={{fields}}`   Lista JSON
  --------------------------------------------------------------------------------------

Un `404` en una búsqueda sin coincidencias no implica necesariamente que
la API esté caída. En GeoExplore se puede tratar como lista vacía y
mostrar "No se encontraron países".

Si recibes `400`, verifica que incluyas `fields`, que los campos estén
separados por comas y que no excedas el límite. Ante errores de
conexión, revisa Internet y reintenta.

## 8. Relación entre Postman y Flutter

  Postman               Flutter
  --------------------- -------------------------------------------
  `base_url`            Constante `baseUrl`
  `fields`              Constante `_fields`
  `GET /all`            `fetchAllCountries()`
  `GET /name/{query}`   `searchCountries(query)`
  Respuesta JSON        `Country.fromJson()`
  Código HTTP / error   Manejo de excepciones en `CountryService`

Ejemplo orientativo:

``` dart
const String baseUrl = 'https://restcountries.com/v3.1';

const String fields =
    'name,cca3,flags,capital,region,subregion,'
    'population,languages,currencies';

final uri = Uri.parse('$baseUrl/all?fields=$fields');
```

Para la búsqueda:

``` dart
final encodedName = Uri.encodeComponent(query.trim());
final uri = Uri.parse(
  '$baseUrl/name/$encodedName?fields=$fields',
);
```

En el servicio Flutter utiliza `package:http`, `async/await`, `Future`,
decodificación UTF-8 y manejo de códigos HTTP, tiempos de espera y
errores de conexión.

## 9. Exportar y respaldar la colección

1.  Guarda todas las solicitudes en `GeoExplore API`.
2.  En el menú de la colección, selecciona **Export**.
3.  Guarda el JSON, por ejemplo en
    `docs/postman/GeoExplore_API.postman_collection.json`.
4.  Si exportas el entorno, revisa el archivo antes de compartirlo.
5.  No publiques tokens, contraseñas ni secretos en GitHub.

## 10. Capturas recomendadas

Guarda evidencias reales en `docs/screenshots/postman/`:

-   `postman_entorno.png`: variables del entorno.
-   `postman_coleccion.png`: carpetas y solicitudes.
-   `postman_all_countries.png`: listado con respuesta 200.
-   `postman_ecuador.png`: búsqueda por nombre.
-   `postman_alpha_ec.png`: búsqueda por código.
-   `postman_tests.png`: pruebas aprobadas.

## 11. Lista de verificación

-   [ ] Entorno `GeoExplore - Desarrollo` creado.
-   [ ] `base_url` configurada.
-   [ ] `fields` configurada.
-   [ ] Colección `GeoExplore API` creada.
-   [ ] Listado de países ejecutado.
-   [ ] Búsqueda por nombre ejecutada.
-   [ ] Búsqueda por código ejecutada.
-   [ ] Consulta por región ejecutada.
-   [ ] Pruebas automáticas aprobadas.
-   [ ] JSON revisado.
-   [ ] Capturas guardadas.
-   [ ] Colección exportada.

## Referencias

-   REST Countries: https://restcountries.com/
-   Paquete HTTP para Dart: https://pub.dev/packages/http
-   Flutter --- datos y backend:
    https://docs.flutter.dev/data-and-backend
-   Postman Learning Center: https://learning.postman.com/docs/

**Resultado esperado:** una colección de Postman organizada y probada
que permita validar las consultas antes de desarrollar `CountryService`
y `Country` en GeoExplore.
