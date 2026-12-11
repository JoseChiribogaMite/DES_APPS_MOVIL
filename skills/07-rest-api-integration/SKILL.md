# Skill 07: Integración API REST

## 1. Objetivo
Implementar y validar la capa de datos remotos (`Country` y `CountryService`) con `package:http`, `async`/`await`, `Future`, decodificación UTF-8 y parseo JSON resiliente a nulos y variaciones de esquema (R2 y R3).

## 2. Responsabilidades
- Verificar en vivo los endpoints gratuitos y sin API key de `apicountries.com` (REST Countries `v3.1` está retirada).
- Construir `Country.fromJson()` y `toJson()` tolerando campos ausentes y `null` (esquema v2 de `apicountries`).
- Implementar `CountryService` con `timeout`, decodificación UTF-8 (`utf8.decode(response.bodyBytes)`), manejo de `404` como búsqueda vacía y errores descriptivos en español.

## 3. Cuándo utilizarlo
- En Paso 2 (verificación API), Paso 3 (`Country`), Paso 4 (`CountryService`) o al ajustar el cliente HTTP y pruebas Postman.

## 4. Contexto y archivos que debe consultar
- [`docs/project/REQUIREMENTS.md`](../../docs/project/REQUIREMENTS.md) (R2, R3)
- [`docs/project/DECISIONS.md`](../../docs/project/DECISIONS.md) (ADR-002, ADR-004)
- [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md) (Pasos 2–4)
- [`Actividad_int_1/README_Postman_GeoExplore.md`](../../Actividad_int_1/README_Postman_GeoExplore.md)

## 5. Procedimiento operativo
1. Probar desde terminal los endpoints reales con `curl -sSL` y verificar código HTTP y estructura JSON devuelta.
2. Confirmar en `DECISIONS.md` (ADR-004) el endpoint activo antes de codificar `CountryService`.
3. Implementar `lib/models/country.dart` con campos `final` no anulables + valores por defecto seguros (`'Sin capital'`, `'Sin región'`, `[]`, `(json['population'] as num?)?.toInt() ?? 0`) usando el esquema v2 de `apicountries` (`name`/`capital` `String`, `languages`/`currencies` lista de objetos, código `alpha3Code` fallback `cioc`).
4. Implementar `lib/services/country_service.dart` aceptando `CountryService({http.Client? client})`, ordenando alfabéticamente en `fetchAllCountries()`, devolviendo `[]` en `404` de búsqueda, usando `.timeout(const Duration(seconds: 12))` y traduciendo `TimeoutException`/`SocketException`/HTTP errores a `Exception` legible.
5. Verificar con `flutter analyze` y pruebas unitarias con JSON reales y `MockClient`.

## 6. Herramientas y comandos permitidos
- `curl -sSL` para inspeccionar endpoints públicos.
- `flutter pub add http`, `flutter analyze`, `flutter test`.

## 7. Archivos que puede modificar
- `docs/project/DECISIONS.md` (solo si cambia el endpoint confirmado).
- En `geo_explore`: `pubspec.yaml` (dependencia `http`), `lib/models/country.dart`, `lib/services/country_service.dart`, `test/country_model_test.dart`.

## 8. Entregables
- Modelo `Country` null-safe (R3) y `CountryService` asíncrono robusto (R2) verificados contra respuesta real de la API.

## 9. Criterios de aceptación
- `Country.fromJson()` no falla ante campos `null` ni al recibir nombres con acentos (`México`, `Perú`).
- `CountryService` maneja `200`, `404` (en búsqueda), timeouts y ausencia de red sin excepciones no capturadas.

## 10. Validaciones
- Respuesta `curl` observada y documentada en `SESSION_LOG.md`.
- `flutter analyze lib/models/country.dart lib/services/country_service.dart` sin issues.
- `flutter test` pasando casos válidos y nulos/incompletos.

## 11. Restricciones
- Prohibido usar `dio` sin actualizar ADR-002 con aprobación del estudiante.
- Prohibido usar `jsonDecode(response.body)` sin `utf8.decode(response.bodyBytes)`.
- Prohibido exponer API keys o credenciales si en el futuro se probara un endpoint autenticado.

## 12. Cómo actualizar la documentación del proyecto
- Registrar resultado real de `curl` y alineación de ADR-004 en `docs/project/DECISIONS.md` y `docs/continuity/SESSION_LOG.md`.
- Actualizar `T-05`, `T-06`, `T-07` en `docs/project/TASKS.md`.
