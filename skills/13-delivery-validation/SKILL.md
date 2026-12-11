# Skill 13: Validación y Preparación de Entrega

## 1. Objetivo
Validar GeoExplore contra la **rúbrica de 30 puntos**, compilar/publicar el APK Release (o grabar el video demo) y congelar `main` antes del cierre, garantizando una entrega sin falsos positivos.

## 2. Responsabilidades
- Auditoría final criterio por criterio contra la rúbrica (30 pts).
- Compilar `flutter build apk --release` y preparar la Release `v1.0.0` (o el video de 2–3 min).
- Verificar el enlace público y el freeze de `main` antes de la fecha/hora límite.

## 3. Cuándo utilizarlo
- En la **Fase 4 / Cierre**: compilación APK/video y validación final (tareas T-22 y T-25).

## 4. Contexto y archivos que debe consultar
- [`docs/project/ACADEMIC_DELIVERABLES.md`](../../docs/project/ACADEMIC_DELIVERABLES.md) (rúbrica de 30 pts y entregables A–D).
- [`docs/project/TESTING_STRATEGY.md`](../../docs/project/TESTING_STRATEGY.md) y [`docs/project/QUALITY_STANDARDS.md`](../../docs/project/QUALITY_STANDARDS.md).
- [`docs/project/TASKS.md`](../../docs/project/TASKS.md) (estado de T-01…T-24).

## 5. Procedimiento operativo
1. Revisar la rúbrica criterio por criterio (Funcionalidad 8, R8 3, Investigación 5, PR 5, Git 3, README 3, PDF 3) con evidencia objetiva.
2. Ejecutar la auditoría final: `flutter analyze`, `flutter test`, `wc -l lib/screens/*.dart`, conteo de commits (`git rev-list --count HEAD`).
3. Compilar `flutter build apk --release` y verificar el `app-release.apk`.
4. Publicar la Release `v1.0.0` en GitHub **solo con autorización explícita del usuario** (o grabar el video demo).
5. Verificar enlaces y congelar `main` (sin commits posteriores a la hora de cierre).

## 6. Herramientas y comandos permitidos
- `flutter analyze`, `flutter test`, `flutter build apk --release`, `wc -l`, `git rev-list --count HEAD`, `git log`.
- `gh` CLI para Releases **solo con autorización**.

## 7. Archivos que puede modificar
- En `geo_explore`: `docs/`, `README.md`, versión en `pubspec.yaml` (para el tag de Release).
- En `DES_APLIC_MOVIL`: `docs/project/TASKS.md`, `docs/continuity/SESSION_LOG.md`.
- **No publicar** Releases, Issues o PR sin autorización.

## 8. Entregables
- Matriz de validación de la rúbrica (30 pts) con evidencia por criterio.
- APK Release publicado o video demo accesible, con enlace en `README.md`.

## 9. Criterios de aceptación
- Todos los criterios de la rúbrica cubiertos con evidencia verificada.
- APK/video accesible desde el enlace público y `main` congelado antes del cierre.

## 10. Validaciones
- Checklist final de rúbrica completado y verificado contra evidencia real (no supuestos).

## 11. Restricciones
- **Prohibido** publicar Releases, abrir Issues o crear/fusionar PR sin autorización del usuario.
- **Prohibido** hacer commits a `main` posteriores a la fecha/hora de cierre de la actividad.

## 12. Cómo actualizar la documentación del proyecto
- Actualizar `T-22` y `T-25` en `docs/project/TASKS.md`.
- Añadir entrada completa de cierre en `docs/continuity/SESSION_LOG.md`.
