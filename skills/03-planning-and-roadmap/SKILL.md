# Skill 03: Planificación y Roadmap

## 1. Objetivo
Organizar el trabajo técnico y colaborativo de GeoExplore por etapas, dependencias, secuencia de `>= 15` commits propios y rotación de colaboración en GitHub con 2 compañeros.

## 2. Responsabilidades
- Mantener sincronizado el roadmap de 4 etapas oficiales con el plan de 16 commits de `proceso.md`.
- Coordinar dependencias entre módulos (`Country` → `CountryService` → `ExplorerScreen`, etc.).
- Planificar la rotación del equipo de 3 (A, B, C), los 2 Issues, los 2 PR enviados (`>= 3` commits c/u) y la fecha límite de entrega.

## 3. Cuándo utilizarlo
- Al iniciar una fase nueva o re-planificar tras bloqueos o cambios de alcance.
- Al preparar la etapa de colaboración en GitHub (definir qué mejora funcional y qué mejora de calidad aportar a compañeros B y C).
- Cuando falte información de calendario o compañeros.

## 4. Contexto y archivos que debe consultar
- [`docs/project/ROADMAP.md`](../../docs/project/ROADMAP.md)
- [`docs/project/TASKS.md`](../../docs/project/TASKS.md)
- [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md) (Secciones 2 y Paso 14)
- [`Actividad_int_1/readme_explicacion.md`](../../Actividad_int_1/readme_explicacion.md) (Secciones 6, 7 y 12)

## 5. Procedimiento operativo
1. Revisar en `TASKS.md` y `SESSION_LOG.md` qué tareas están completadas con evidencia y qué bloqueos existen.
2. Verificar prerequisitos antes de habilitar tareas dependientes (ej. no iniciar Paso 8 antes de Paso 4, 6 y 7).
3. En planificación de commits: asegurar que cada commit representa un avance lógico real en Conventional Commits hasta superar `>= 15` commits propios antes de la entrega.
4. En planificación colaborativa: confirmar rotación A/B/C, verificar que el tema de investigación (`Provider`) no se repite en el equipo y elegir 1 mejora funcional (ej. filtro por región con `ChoiceChip` o pull-to-refresh) y 1 mejora de calidad (ej. pruebas unitarias, accesibilidad o refactorización de widget) para los compañeros.
5. Actualizar prioridades y siguiente paso accionable.

## 6. Herramientas y comandos permitidos
- Lectura de documentos y `git log --oneline` para contar commits reales en `geo_explore`.

## 7. Archivos que puede modificar
- `docs/project/ROADMAP.md`
- `docs/project/TASKS.md`
- `docs/continuity/SESSION_LOG.md`

## 8. Entregables
- Plan de trabajo ordenado con dependencias, responsables y gates de salida.
- Tablero `TASKS.md` actualizado.

## 9. Criterios de aceptación
- Cada tarea pendiente tiene dependencias claras, Skill asignado y criterio de verificación.
- El plan cumple los mínimos cuantitativos: `>= 15` commits propios, `2` Issues, `2` PR enviados (`>= 3` commits c/u), `2` PR recibidos.

## 10. Validaciones
- Comprobar que las fechas planificadas respetan el freeze de `main` antes de la fecha límite académica.

## 11. Restricciones
- Prohibido planificar commits artificiales sin valor técnico real solo para sumar número.
- Prohibido iniciar programación en `geo_explore` si la fase actual requiere confirmación previa o si el usuario pidió solo planificación.

## 12. Cómo actualizar la documentación del proyecto
- Ajustar estados y dependencias en `docs/project/ROADMAP.md` y `docs/project/TASKS.md`.
- Registrar el plan y el próximo paso recomendado en `docs/continuity/SESSION_LOG.md`.
