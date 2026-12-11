# Skill 11: Seguridad Móvil

## 1. Objetivo
Verificar que GeoExplore no expone secretos, usa únicamente **HTTPS**, valida de forma defensiva el JSON externo y configura correctamente los permisos de Android para builds release, sin introducir dependencias de seguridad no solicitadas.

## 2. Responsabilidades
- Auditar el repositorio en busca de secretos, tokens, claves o contraseñas hardcodeadas.
- Verificar que los endpoints son HTTPS y que `android.permission.INTERNET` está presente en el manifest de `main`.
- Revisar la validación defensiva del modelo `Country` (sin `!` ni casts inseguros sobre JSON externo).
- Detectar logs sensibles (`print`, `debugPrint`) y archivos de configuración comprometedores en Git.

## 3. Cuándo utilizarlo
- En el **Paso 13** (`proceso.md`): auditoría previa a la finalización del desarrollo.
- Antes de compilar el APK Release (**Paso 15b**).
- Antes de publicar cualquier versión en GitHub Releases.

## 4. Contexto y archivos que debe consultar
- [`docs/project/QUALITY_STANDARDS.md`](../../docs/project/QUALITY_STANDARDS.md) (secciones 1.1, 1.3 y seguridad).
- [`docs/project/REQUIREMENTS.md`](../../docs/project/REQUIREMENTS.md) (requisitos no funcionales).
- [`docs/project/DECISIONS.md`](../../docs/project/DECISIONS.md) (ADR-002, ADR-004).
- [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md) (Paso 1, permiso INTERNET).

## 5. Procedimiento operativo
1. Buscar secretos y tokens en todo el repo (`api[_-]?key`, `token`, `secret`, `password`, `Authorization`, `Bearer`).
2. Verificar `android/app/src/main/AndroidManifest.xml` → `<uses-permission android:name="android.permission.INTERNET"/>`.
3. Confirmar que la URL base y los endpoints usan `https://` (no HTTP plano).
4. Revisar `lib/models/country.dart` para garantizar parseo defensivo (`??`, `?.`, `tryParse`, sin `as int` ni `!` sobre JSON).
5. Revisar que no se imprimen datos sensibles ni claves en logs.

## 6. Herramientas y comandos permitidos
- `grep`/búsqueda de patrones de secretos, lectura de archivos, `git log -p` (historial de cambios sospechosos).
- `flutter analyze` para detectar lints de seguridad y errores.
- No se requieren herramientas SAST externas para el alcance de esta app.

## 7. Archivos que puede modificar
- En `geo_explore`: `android/app/src/main/AndroidManifest.xml` y correcciones de seguridad en `lib/` (con aprobación).
- En `DES_APLIC_MOVIL`: `docs/project/TASKS.md`, `docs/project/DECISIONS.md`, `docs/continuity/SESSION_LOG.md`.

## 8. Entregables
- Checklist de seguridad cumplido ítem por ítem con evidencia.
- Reporte de hallazgos y mitigaciones aplicadas.

## 9. Criterios de aceptación
- **0 secretos/tokens** en el repositorio.
- Solo HTTPS; permiso `INTERNET` presente en el manifest de Android.
- Modelo `Country` sin operador `!` ni casts inseguros sobre datos externos.

## 10. Validaciones
- La búsqueda de patrones de secretos devuelve **0 coincidencias** reales.
- El manifest y la URL base verificados por lectura directa.

## 11. Restricciones
- No introducir paquetes de seguridad no solicitados.
- No publicar, subir claves ni modificar el manifest de forma destructiva sin autorización.

## 12. Cómo actualizar la documentación del proyecto
- Actualizar `T-16` en `docs/project/TASKS.md`.
- Registrar mitigaciones en `docs/continuity/SESSION_LOG.md` y decisiones nuevas en `DECISIONS.md`.
