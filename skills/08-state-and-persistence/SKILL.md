# Skill 08: Gestión de Estado y Persistencia

## 1. Objetivo
Implementar `FavoritesProvider` con `Provider` (`ChangeNotifier` + `MultiProvider`) como técnica de investigación aplicada y `shared_preferences` para persistencia local de favoritos entre cierres de la app (R6).

## 2. Responsabilidades
- Mantener una separación clara y explicable entre estado compartido en memoria (`Provider`) y almacenamiento persistente en disco (`SharedPreferences`).
- Evitar condiciones de carrera durante `loadFavorites()` vs `toggleFavorite()` y revertir estado en memoria si falla el guardado en disco.
- Garantizar actualización reactiva instantánea en `ExplorerScreen`, `CountryDetailScreen` y `FavoritesScreen`.

## 3. Cuándo utilizarlo
- En Paso 5 (`FavoritesProvider`), Paso 10 (`FavoritesScreen` + `MultiProvider`) y pruebas de persistencia de R6.
- Al redactar o explicar la sección de Investigación Aplicada del `README.md` y PDF.

## 4. Contexto y archivos que debe consultar
- [`docs/project/REQUIREMENTS.md`](../../docs/project/REQUIREMENTS.md) (R6 e Investigación Aplicada)
- [`docs/project/ARCHITECTURE.md`](../../docs/project/ARCHITECTURE.md)
- [`docs/project/DECISIONS.md`](../../docs/project/DECISIONS.md) (ADR-001, ADR-003)
- [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md) (Pasos 5 y 10)
- [`Actividad_int_1/readme_app_actint1.md`](../../Actividad_int_1/readme_app_actint1.md) (Sección 8)

## 5. Procedimiento operativo
1. Confirmar dependencias `provider` y `shared_preferences` en `pubspec.yaml`.
2. Crear `lib/providers/favorites_provider.dart` extendiendo `ChangeNotifier`:
   - `final Set<String> _favoriteCodes = {};`
   - `static const String _storageKey = 'favorite_country_codes';`
   - Getters inmutables: `Set<String> get favoriteCodes => Set.unmodifiable(_favoriteCodes);`, `bool get isLoaded`, `int get count`.
   - `loadFavorites()`: leer `SharedPreferences.getInstance()` y usar `_favoriteCodes.addAll(stored)` (no `.clear()`) para prevenir condición de carrera si el usuario marcó un favorito antes de finalizar la lectura inicial.
   - `toggleFavorite(String code)`: validar `code.trim().isNotEmpty`, actualizar en memoria, notificar inmediatamente (`notifyListeners()`), persistir con `setStringList`; si la escritura falla, revertir y volver a notificar.
3. Integrar `ChangeNotifierProvider(create: (_) => FavoritesProvider()..loadFavorites())` dentro de `MultiProvider` en `lib/main.dart`.
4. Conectar `Selector<FavoritesProvider, bool>` o `context.watch<FavoritesProvider>()` en `CountryCard`, `CountryDetailScreen` y `FavoritesScreen`.
5. Verificar cierre completo de la app (no Hot Reload/Restart) y reapertura conservando favoritos.

## 6. Herramientas y comandos permitidos
- `flutter pub add provider shared_preferences`, `flutter analyze`, `flutter test`, `flutter run`.

## 7. Archivos que puede modificar
- En `geo_explore`: `lib/providers/favorites_provider.dart`, `lib/main.dart`, `lib/screens/favorites_screen.dart` (y consumo en `country_card.dart` / `country_detail_screen.dart`), más pruebas en `test/`.

## 8. Entregables
- `FavoritesProvider` funcional, `MultiProvider` integrado y persistencia R6 verificada tras cierre total.

## 9. Criterios de aceptación
- Marcar/desmarcar un favorito en `CountryDetailScreen` actualiza inmediatamente `ExplorerScreen` y `FavoritesScreen` sin `setState` en cascada.
- Al cerrar completamente la app y reabrirla, los favoritos persisten intactos.
- `FavoritesProvider` maneja códigos vacíos y errores de persistencia sin dejar estado corrupto.

## 10. Validaciones
- Prueba unitaria con `SharedPreferences.setMockInitialValues(...)`.
- Prueba real en dispositivo/emulador con cierre total de proceso y captura de evidencia (`docs/screenshots/persistencia.png`).

## 11. Restricciones
- Prohibido reemplazar `Provider` por `Riverpod`, `GetX` o `sqflite` sin autorización explícita y actualización de ADR-001/ADR-003.
- Prohibido usar `SharedPreferences` para datos sensibles.

## 12. Cómo actualizar la documentación del proyecto
- Actualizar `T-08`, `T-13`, `T-14` en `docs/project/TASKS.md` con evidencia real.
- Documentar en `docs/continuity/SESSION_LOG.md` dificultades encontradas (útil para el apartado de Investigación en README/PDF).
