# Skill 02: Ingeniería de Requisitos

## 1. Objetivo
Garantizar la trazabilidad exacta entre el documento académico oficial (`Actividad_Integradoradocx.docx`), las guías derivadas y cada requisito técnico (R1–R8), funcional, de investigación y colaboración de GeoExplore.

## 2. Responsabilidades
- Verificar cada requisito R1–R8 y criterio de la rúbrica de 30 puntos contra la fuente académica original.
- Traducir requisitos en criterios de aceptación verificables sin inventar ni omitir exigencias.
- Detectar desviaciones de alcance, cambios de API o conflictos entre guías (`README_Postman_GeoExplore.md` vs `proceso.md`).

## 3. Cuándo utilizarlo
- Antes de implementar una nueva pantalla, servicio, formulario o mejora funcional.
- Al evaluar si una propuesta de cambio o mejora de PR altera el cumplimiento de R1–R8.
- Cuando exista duda sobre qué exige el docente frente a qué es una sugerencia opcional.

## 4. Contexto y archivos que debe consultar
- [`Actividad_int_1/Actividad_Integradoradocx.docx`](../../Actividad_int_1/Actividad_Integradoradocx.docx) (fuente autoritativa)
- [`Actividad_int_1/readme_explicacion.md`](../../Actividad_int_1/readme_explicacion.md)
- [`docs/project/REQUIREMENTS.md`](../../docs/project/REQUIREMENTS.md)
- [`docs/project/ACADEMIC_DELIVERABLES.md`](../../docs/project/ACADEMIC_DELIVERABLES.md)

## 5. Procedimiento operativo
1. Extraer o revisar el enunciado exacto en `Actividad_Integradoradocx.docx` para el requisito evaluado.
2. Verificar en `REQUIREMENTS.md` que el criterio mínimo y la implementación prevista coincidan sin pérdida de alcance.
3. Validar que ninguna propuesta técnica sustituya tecnologías obligatorias o omita reglas (ej. `< 250` líneas en R8, `>= 2` reglas en R7, `>= 3` pantallas en R1).
4. Documentar criterios de aceptación observables y pruebas asociadas en `TESTING_STRATEGY.md`.
5. Si surge una discrepancia externa (ej. endpoint retirado en REST Countries), documentarla en `DECISIONS.md` manteniendo cumplimiento literal de "API gratuita y sin clave".

## 6. Herramientas y comandos permitidos
- Lectura de documentos Markdown y extracción de texto `.docx` con Python en modo solo lectura.
- Búsqueda de texto (`rg`, `grep`).

## 7. Archivos que puede modificar
- `docs/project/REQUIREMENTS.md`
- `docs/project/DECISIONS.md`
- `docs/project/TASKS.md`
- `docs/continuity/SESSION_LOG.md`

## 8. Entregables
- Matriz de trazabilidad actualizada (R1–R8, Investigación, Colaboración, Anexos A/B).
- Lista de criterios de aceptación verificables por requisito.

## 9. Criterios de aceptación
- El 100% de los requisitos R1–R8 y criterios de rúbrica tienen origen comprobable en `Actividad_Integradoradocx.docx`.
- Cualquier propuesta adicional está etiquetada como `[PROPUESTA NUEVA]` o `[DECISIÓN EXISTENTE]`, nunca disfrazada de requisito obligatorio.

## 10. Validaciones
- Cotejo cruzado entre `REQUIREMENTS.md`, `ACADEMIC_DELIVERABLES.md` y el texto de `Actividad_Integradoradocx.docx`.

## 11. Restricciones
- Prohibido modificar o sobrescribir `Actividad_Integradoradocx.docx`.
- Prohibido eliminar o rebajar requisitos de la rúbrica de 30 puntos.

## 12. Cómo actualizar la documentación del proyecto
- Reflejar aclaraciones o criterios en `docs/project/REQUIREMENTS.md`.
- Registrar decisiones derivadas en `docs/project/DECISIONS.md`.
- Registrar verificación en `docs/continuity/SESSION_LOG.md`.
