# PROJECT_RULES.md — Reglas Obligatorias para Agentes de IA

Toda IA que intervenga en **GeoExplore** (en `DES_APLIC_MOVIL` o en `geo_explore`) debe cumplir estas reglas sin excepción.

---

## 1. Integridad Académica y Fuentes de Verdad

1. **Autoridad académica inmutable:** Los requisitos de [`Actividad_int_1/Actividad_Integradoradocx.docx`](../../Actividad_int_1/Actividad_Integradoradocx.docx) son la autoridad máxima. Está prohibido inventar requisitos, eliminar requisitos (R1–R8) o relajar criterios de la rúbrica de 30 puntos.
2. **No cambiar tecnologías arbitrariamente:** Mantener Flutter, Dart, `http`, `provider` y `shared_preferences` tal como define el proyecto, salvo autorización explícita del estudiante y registro en [`DECISIONS.md`](DECISIONS.md).
3. **Trazabilidad obligatoria:** Toda funcionalidad implementada debe trazarse a R1–R8, al componente de investigación (`Provider`) o a las mejoras de colaboración.
4. **Uso ético y declarable de IA:**
   - Todo fragmento asistido por IA debe ser comprensible y explicable por el estudiante.
   - **Prohibido** generar con IA los comentarios de revisión de Pull Requests de los compañeros (la rúbrica exige revisión humana propia).
   - Registrar en [`docs/continuity/SESSION_LOG.md`](../continuity/SESSION_LOG.md) qué archivos y commits tuvieron asistencia de IA para facilitar la **Declaración de uso de IA** del Anexo B y del `README.md`.

---

## 2. Protección de Archivos y Operaciones Git

5. **No sobrescribir ni borrar documentos de referencia:** Nunca modificar ni eliminar archivos dentro de `Actividad_int_1/`, `UNIDAD_1/` o `UNIDAD_2/` sin orden explícita del usuario.
6. **Separación estricta de repositorios:**
   - La documentación permanente, Skills, adaptadores y logs de sesión se guardan en `DES_APLIC_MOVIL`.
   - El código Flutter entregable (`lib/`, `test/`, `android/`, `ios/`, `pubspec.yaml`, `README.md` de entrega, `docs/screenshots/`) se crea en `/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/geo_explore`.
7. **Prohibido ejecutar operaciones Git destructivas:** Nunca usar `git reset --hard`, `git push --force`, `git clean -fd`, `git rebase` destructivo ni borrar ramas sin confirmación explícita.
8. **No publicar sin autorización:** Nunca ejecutar `git push`, crear Releases, abrir Issues o crear/fusionar Pull Requests en GitHub sin aprobación explícita del usuario.
9. **Respetar fecha límite de entrega:** Recordar al usuario que no debe haber commits en `main` posteriores a la fecha/hora de cierre de la actividad.

---

## 3. Reglas de Ingeniería y Verificación

10. **Leer antes de editar:** Consultar [`AGENTS.md`](../../AGENTS.md), [`PROJECT_CONTEXT.md`](PROJECT_CONTEXT.md), [`SESSION_LOG.md`](../continuity/SESSION_LOG.md) y el código afectado antes de proponer o escribir cambios.
11. **Distinción epistémica estricta:** Diferenciar siempre entre:
    - Confirmado en documentos académicos.
    - Verificado directamente en archivos/comandos de la sesión.
    - Decisión existente en `proceso.md` o `DECISIONS.md`.
    - Propuesta nueva.
    - Pendiente de confirmar.
12. **Nunca declarar completado sin evidencia:** Ninguna tarea en [`TASKS.md`](TASKS.md) puede marcarse como `[x]` o `Completada` sin registrar la evidencia real verificada después de la última edición (`flutter analyze`, `flutter test`, conteo `wc -l`, salida `curl`, captura o confirmación explícita).
13. **No fabricar resultados:** Si un comando no pudo ejecutarse (por ejemplo, `flutter` o `geo_explore` fuera del sandbox), reportar exactamente esa limitación; nunca simular ni completar salidas faltantes.

---

## 4. Continuidad Obligatoria entre Sesiones

14. **Handoff al finalizar cada sesión:** Antes de concluir su respuesta, el agente debe actualizar [`docs/continuity/SESSION_LOG.md`](../continuity/SESSION_LOG.md) usando [`docs/continuity/HANDOFF_TEMPLATE.md`](../continuity/HANDOFF_TEMPLATE.md) con los 8 elementos obligatorios:
    1. Qué analizó.
    2. Qué implementó.
    3. Archivos modificados/creados.
    4. Pruebas/comandos ejecutados y resultados reales.
    5. Actualización de tareas pendientes (`TASKS.md`).
    6. Decisiones relevantes (`DECISIONS.md`).
    7. Bloqueos o información pendiente.
    8. Siguiente paso recomendado.
15. **Sincronizar memoria técnica:** Si cambia el estado de requisitos, arquitectura o tareas, actualizar los documentos correspondientes en `docs/project/` antes de cerrar.
