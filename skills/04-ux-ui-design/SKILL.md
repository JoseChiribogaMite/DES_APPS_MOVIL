# Skill 04: Diseño UX/UI Flutter

## 1. Objetivo
Diseñar interfaces claras, responsivas y accesibles en Material 3 para GeoExplore, cubriendo todas las vistas exigidas (Explorador, Detalle, Favoritos) y estados visuales de R4, R5 y R7 sin exceder 250 líneas por pantalla.

## 2. Responsabilidades
- Definir la jerarquía visual de `ExplorerScreen`, `CountryDetailScreen`, `FavoritesScreen` y widgets (`CountryCard`, `SearchForm`, `LoadingView`, `ErrorView`).
- Garantizar legibilidad, prevención de `RenderFlex overflow` y retroalimentación clara ante errores de red, búsquedas vacías y validaciones de formulario.
- Cuidar que las pantallas resultantes permitan capturas limpias y comprensibles para Anexo A y Anexo B.

## 3. Cuándo utilizarlo
- Antes de codificar cualquier pantalla o widget en `lib/screens/` o `lib/widgets/`.
- Al corregir problemas visuales (`overflow`, recortes de texto, contraste, mensajes confusos) o al diseñar mejoras de accesibilidad/UI en PRs.

## 4. Contexto y archivos que debe consultar
- [`docs/project/REQUIREMENTS.md`](../../docs/project/REQUIREMENTS.md) (R1, R4, R5, R7, R8)
- [`docs/project/ARCHITECTURE.md`](../../docs/project/ARCHITECTURE.md)
- [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md) (Pasos 6–11)
- [`Actividad_int_1/geoexplore_readme_assets/pantallas_geoexplore.png`](../../Actividad_int_1/geoexplore_readme_assets/pantallas_geoexplore.png)
- [`UNIDAD_2/Listas_y_tarjetas_Flutter.pdf`](../../UNIDAD_2/Listas_y_tarjetas_Flutter.pdf)

## 5. Procedimiento operativo
1. Revisar los elementos obligatorios por pantalla:
   - **Explorador:** `AppBar` con título `"GeoExplore"` y acceso a `FavoritesScreen` con contador/badge; `SearchForm` con botón `"Buscar"` y limpiar; cuerpo con `LoadingView`, `ErrorView`, estado vacío con `"Ver todos"` o `RefreshIndicator` + `ListView.builder`.
   - **Tarjeta (`CountryCard`):** bandera PNG (`64x44`, `BoxFit.cover`, `errorBuilder`), nombre en negrita (`maxLines: 1, overflow: TextOverflow.ellipsis`) dentro de `Expanded`, capital, región y botón de favorito accesible (`tooltip`).
   - **Detalle (`CountryDetailScreen`):** bandera grande con bordes redondeados y `errorBuilder`, nombre común/oficial, botón favorito en `AppBar`, filas claras de código, capital, región/subregión, población formateada, idiomas y monedas.
   - **Favoritos (`FavoritesScreen`):** estado vacío instructivo o `ListView.builder` de `CountryCard`.
2. Configurar tema Material 3 consistente (`useMaterial3: true`, `colorSchemeSeed`).
3. Verificar accesibilidad básica: tooltips en `IconButton`, mensajes de error en español comprensibles para usuario final, área táctil adecuada.
4. Confirmar que la composición visual delega subcomponentes a `lib/widgets/` para mantener pantallas `< 250` líneas.

## 6. Herramientas y comandos permitidos
- Lectura de archivos visuales y docs del curso (`UNIDAD_2/`).
- En `geo_explore`: `flutter run` (inspección visual) y `flutter analyze`.

## 7. Archivos que puede modificar
- Documentación de diseño en `docs/project/ARCHITECTURE.md` (sección UX/UI si aplica).
- En `geo_explore` (cuando esté en fase de desarrollo): `lib/main.dart` (tema), `lib/widgets/*.dart`, `lib/screens/*.dart`.

## 8. Entregables
- Especificación visual o implementación de widgets/pantallas Material 3 sin overflow y con todos los estados R5/R7 visibles.

## 9. Criterios de aceptación
- Cero errores `RenderFlex overflow` con nombres largos (ej. `"Saint Vincent and the Grenadines"`).
- Mensajes de validación rojos claramente visibles en `SearchForm`.
- Estados de carga, error (con `"Reintentar"`) y vacío diferenciables visualmente.

## 10. Validaciones
- Inspección en emulador/dispositivo probando nombres largos, banderas sin conexión (`errorBuilder`), texto vacío y pantalla pequeña.
- `wc -l lib/screens/*.dart` (`< 250`).

## 11. Restricciones
- Prohibido incluir animaciones o dependencias visuales pesadas que compliquen R8 sin justificación.
- Prohibido acoplar lógica HTTP dentro de widgets visuales.

## 12. Cómo actualizar la documentación del proyecto
- Documentar decisiones visuales o widgets nuevos en `docs/project/ARCHITECTURE.md` y actualizar `TASKS.md` / `SESSION_LOG.md`.
