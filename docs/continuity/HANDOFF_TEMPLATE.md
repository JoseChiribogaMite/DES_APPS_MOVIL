# HANDOFF_TEMPLATE.md — Plantilla de Cierre de Sesión

> **Uso obligatorio:** Al finalizar cada sesión de trabajo en `DES_APLIC_MOVIL` o en `geo_explore`, todo agente debe añadir una entrada nueva en [`SESSION_LOG.md`](SESSION_LOG.md) siguiendo exactamente esta plantilla. Es la Regla 14 de [`PROJECT_RULES.md`](../project/PROJECT_RULES.md) y el mecanismo de continuidad entre agentes (Fase 5 del sistema de conocimiento).

---

## Estructura de la entrada (copiar y completar)

```markdown
## Sesión #NNN — AAAA-MM-DD

### 1. Qué analizó
- Documentos leídos, repos y archivos inspeccionados, hallazgos clave.

### 2. Qué implementó
- Cambios reales realizados (o "ninguno" si fue solo análisis).

### 3. Archivos modificados / creados
- `ruta/archivo` — descripción breve del cambio.

### 4. Pruebas y comandos ejecutados (resultados reales)
- `comando` → salida real (exit code, líneas clave, conteo).
- Si un comando no pudo ejecutarse (herramienta ausente, sandbox, permisos), registrarlo explícitamente como **NO ejecutado** y por qué.

### 5. Actualización de tareas (`docs/project/TASKS.md`)
- `T-XX`: estado anterior → estado nuevo, con la evidencia que lo respalda.

### 6. Decisiones relevantes (`docs/project/DECISIONS.md`)
- `ADR-XXX`: descripción y estado (Aceptada / Propuesta / Pendiente).

### 7. Bloqueos e información pendiente
- Datos del equipo faltantes, endpoints sin confirmar, decisiones abiertas.

### 8. Siguiente paso recomendado
- Una línea concreta y accionable.
```

---

## Reglas de honestidad (no negociables)

1. **Nunca declarar una tarea completada sin evidencia** verificada tras la última edición.
2. **Distinguir siempre el nivel epistémico** de cada afirmación:
   - `[CONFIRMADO EN DOCS]` — aparece en los documentos académicos.
   - `[VERIFICADO EN CÓDIGO/COMANDO]` — observado directamente en esta sesión.
   - `[DECISIÓN EXISTENTE]` — registrado en `proceso.md` o `DECISIONS.md`.
   - `[PROPUESTA NUEVA]` — sugerido por el agente, aún no aprobado.
   - `[PENDIENTE DE CONFIRMAR]` — dato aún no disponible.
3. **No simular salidas:** si `flutter`, `geo_explore`, `curl` o cualquier herramienta no está accesible, reportarlo como limitación, jamás inventar el resultado.
4. **Nunca sobreescribir** documentos de referencia (`Actividad_int_1/`, `UNIDAD_1/`, `UNIDAD_2/`).
5. Registrar explícitamente qué fragmentos/cambios tuvieron **asistencia de IA**, para facilitar la **Declaración de Uso de IA** del Anexo B y del `README.md`.
