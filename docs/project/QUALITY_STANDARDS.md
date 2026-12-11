# QUALITY_STANDARDS.md — Estándares de Calidad y Convenciones

Criterios técnicos exigidos para alcanzar puntaje **Excelente** en Funcionalidad (8 pts), Calidad y Organización R8 (3 pts) y Flujo Git (3 pts).

---

## 1. Estándares de Código Dart y Flutter

### 1.1 Sound Null Safety (alineado a `UNIDAD_1/Intro Dart/`)
- **Prohibido** usar el operador `!` (*Null check operator*) sobre datos de red, mapas JSON o colecciones sin validación explícita previa.
- **Prohibido** usar casts inseguros (`json['population'] as int`) sobre JSON externo; usar conversiones defensivas (`(json['population'] as num?)?.toInt() ?? 0`).
- Preferir `??`, `?.`, `if (x != null)` y `int.tryParse(...) ?? 0` ante entradas externas o de usuario.
- Modelar contratos claros desde la capa de datos (`String` no anulable con fallback cuando corresponda vs `String?` cuando la ausencia tenga significado de dominio).

### 1.2 Organización y Modularidad (R8)
- **Límite estricto de pantallas:** Todo archivo en `lib/screens/*.dart` debe tener **estrictamente menos de 250 líneas** (`wc -l < 250`). Objetivo recomendado: **130–180 líneas**.
- Extraer widgets repetidos o complejos a `lib/widgets/` (ej. si un estado vacío crece demasiado, crear `empty_view.dart`).
- Usar constructores `const` siempre que sea posible.
- Liberar controladores (`TextEditingController.dispose()`) en todo `StatefulWidget` que los cree.
- Verificar `if (!mounted) return;` antes de invocar `setState()` tras cualquier `await`.

### 1.3 Robustez de Red e Interfaz
- Decodificar respuestas HTTP con `utf8.decode(response.bodyBytes)` para preservar tildes y caracteres latinos.
- Definir `timeout` explícito en peticiones HTTP (ej. 12 segundos).
- Prevenir `RenderFlex overflow` en tarjetas y detalles usando `Expanded`, `Flexible`, `maxLines` y `TextOverflow.ellipsis`.
- Configurar `errorBuilder` en todo `Image.network` (banderas) para no romper la UI si falla la carga de imagen.

### 1.4 Análisis Estático
- `flutter analyze` debe terminar con **0 errores y 0 advertencias (issues)**.

---

## 2. Convenciones de Nombres

| Elemento | Convención | Ejemplo en GeoExplore |
|---|---|---|
| Archivos y carpetas | `snake_case` | `country_detail_screen.dart`, `favorites_provider.dart` |
| Clases, enums, widgets | `PascalCase` | `Country`, `CountryService`, `ExplorerScreen` |
| Variables, métodos, parámetros | `camelCase` | `fetchAllCountries`, `favoriteCodes`, `isFavorite` |
| Privados de librería/clase | prefijo `_` | `_favoriteCodes`, `_storageKey`, `_loadCountries` |
| Constantes | `camelCase` o `lowerCamelCase` (`static const`) | `_baseUrl`, `_storageKey` |

---

## 3. Estándares de Git y GitHub `[CONFIRMADO EN DOCS]`

- **Conventional Commits obligatorios:**
  - `chore:` inicialización, dependencias, configuración.
  - `feat:` nueva funcionalidad o pantalla/widget.
  - `fix:` corrección de errores, estados de carga/red o bugs de UI.
  - `refactor:` reorganización, limpieza de lints, reducción de líneas.
  - `test:` pruebas unitarias o de widgets.
  - `docs:` README, capturas, documentación.
- **Nombres de ramas en repositorios de compañeros:**
  - `feature/<usuario-github>-<mejora-corta>` (ej. `feature/JoseChiribogaMite-filtro-region`)
  - `fix/<usuario-github>-<mejora-corta>`
- **Volumen mínimo:**
  - `>= 15` commits progresivos reales en `geo_explore` (`main`).
  - `>= 3` commits reales por cada PR aportado a compañeros (2 PR = `>= 6` commits en repos ajenos).
- **Revisiones de PR recibidos:**
  - Mínimo **2 comentarios útiles, técnicos y redactados por el estudiante** (no por IA) por cada PR recibido.
  - Nunca hacer push directo a `main` ajeno ni fusionar un PR propio.

---

## 4. Documentos Relacionados

- Arquitectura destino: [`ARCHITECTURE.md`](ARCHITECTURE.md)
- Estrategia de pruebas y auditoría: [`TESTING_STRATEGY.md`](TESTING_STRATEGY.md)
- Seguridad móvil: [`../../skills/11-mobile-security/SKILL.md`](../../skills/11-mobile-security/SKILL.md)
