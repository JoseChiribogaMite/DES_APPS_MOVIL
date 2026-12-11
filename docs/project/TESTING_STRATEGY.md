# TESTING_STRATEGY.md — Estrategia de Pruebas y Validación

Estrategia integral de verificación para garantizar el cumplimiento real de **R1–R8** sin falsos positivos ni afirmaciones sin evidencia.

---

## 1. Niveles de Prueba

### Nivel 1: Verificación de Contrato API (Pre-desarrollo y Red)
- **Herramientas:** `curl` y/o Postman (`Actividad_int_1/README_Postman_GeoExplore.md`).
- **Qué validar:**
  1. Endpoint de listado responde HTTP `200`, JSON tipo lista no vacía, con campos esperados (`name`, código 3 letras, `flags.png`, `capital`, `region`, `subregion`, `population`, `languages`, `currencies`).
  2. Endpoint de búsqueda válida (ej. `ecuador`) responde HTTP `200`.
  3. Endpoint de búsqueda inexistente (ej. `zzzzzz`) responde `404` o lista vacía (manejable como estado vacío en `CountryService`).

### Nivel 2: Pruebas Unitarias (`test/country_model_test.dart`, etc.)
- **Requisito mínimo (`proceso.md` Paso 12):**
  1. Parseo completo de JSON real de un país (esquema `apicountries`).
  2. Parseo resiliente ante campos `null` o faltantes (`capital`, `region`, `subregion`, `languages`, `currencies`, `population`), verificando que no lanza excepciones.
  3. Serialización `toJson()` consistente.
- **Ampliación recomendada `[PROPUESTA NUEVA]`:**
  - Pruebas unitarias de `CountryService` usando `http/testing.dart` (`MockClient`) validando: `200` con UTF-8, `404` retornando `[]` y error HTTP `500` lanzando `Exception`.
  - Pruebas unitarias de `FavoritesProvider` con `SharedPreferences.setMockInitialValues({})` verificando carga inicial, `toggleFavorite` y persistencia simulada.
  - Actualizar o reemplazar `test/widget_test.dart` generado por `flutter create` para evitar que falle por ausencia de `MyApp` contador.

### Nivel 3: Análisis Estático y Auditoría Estructural (R8)
Script auditor automático (`check_geo_explore.sh` propuesto en `proceso.md` Paso 13, ubicable en `Actividad_int_1/` fuera de `geo_explore`):
1. `wc -l lib/screens/*.dart` → **todos `< 250` líneas**.
2. `flutter analyze` → **0 errores, 0 advertencias**.
3. `flutter test` → **100% pruebas aprobadas**.
4. `git rev-list --count HEAD` → verificar progreso hacia `>= 15` commits.

### Nivel 4: Pruebas Funcionales / Manuales en Dispositivo o Emulador (R1, R4, R5, R6, R7)
Deben ejecutarse y capturarse (para `docs/screenshots/` y PDF Anexo B):

| Escenario | Acción del usuario | Resultado esperado | Requisito |
|---|---|---|---|
| **Carga inicial** | Abrir la app con red activa | Muestra `LoadingView` y luego `ListView.builder` de países con banderas | R2, R4, R5 |
| **Validación vacía** | Pulsar `"Buscar"` con texto vacío | Error rojo en `TextFormField`, sin petición HTTP | R7 |
| **Validación longitud** | Buscar `"a"` (1 carácter) | Error rojo `"Escribe al menos 2 caracteres"` | R7 |
| **Validación caracteres** | Buscar `"123"` o `"ec@"` | Error rojo `"Solo se permiten letras y espacios"` | R7 |
| **Búsqueda válida** | Buscar `"Ecuador"` o `"Perú"` | Muestra coincidencia con tildes correctas | R2, R7 |
| **Búsqueda sin resultados** | Buscar `"zzzzz"` | Estado vacío claro con opción para volver a todos | R5 |
| **Detalle y navegación** | Tocar tarjeta de país | Abre `CountryDetailScreen` con datos completos del país | R1 |
| **Provider en vivo** | Marcar/desmarcar favorito en Detalle y volver | `ExplorerScreen` refleja cambio inmediatamente sin recargar | Inv. |
| **Sin internet y reintento** | Activar modo avión, abrir/buscar; luego reconectar y pulsar `"Reintentar"` | Muestra `ErrorView` sin crash; al reintentar recarga lista | R5 |
| **Persistencia en frío** | Marcar 2–3 favoritos, **cerrar totalmente la app** (no Hot Restart), reabrir | Favoritos siguen marcados y visibles en `FavoritesScreen` | R6 |
| **APK Release (si aplica)** | Instalar `app-release.apk` en dispositivo/emulador | Consulta internet real (valida `android.permission.INTERNET` en `main`) | Entrega |

---

## 2. Regla de Honestidad en Reportes de Prueba `[CONFIRMADO EN DOCS + PROJECT_RULES]`

- Solo reportar `flutter test` o `flutter analyze` como aprobados si se ejecutaron **después de la última modificación** y pasaron al 100%.
- Distinguir siempre entre pruebas automatizadas ejecutadas en terminal y pruebas manuales en emulador/dispositivo.

---

## 3. Documentos Relacionados

- Estándares de calidad: [`QUALITY_STANDARDS.md`](QUALITY_STANDARDS.md)
- Skill de Testing y QA: [`../../skills/09-testing-and-qa/SKILL.md`](../../skills/09-testing-and-qa/SKILL.md)
- Entregables y capturas: [`ACADEMIC_DELIVERABLES.md`](ACADEMIC_DELIVERABLES.md)
