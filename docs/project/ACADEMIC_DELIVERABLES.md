# ACADEMIC_DELIVERABLES.md — Rúbrica (30 pts) y Entregables Universitarios

> **Fuente autoritativa:** [`Actividad_int_1/Actividad_Integradoradocx.docx`](../../Actividad_int_1/Actividad_Integradoradocx.docx). `[CONFIRMADO EN DOCS]`

---

## 1. Rúbrica Oficial de Evaluación (30 puntos individuales)

| # | Criterio | Puntos | Nivel Excelente |
|---|---|---|---|
| 1 | **Funcionalidad (R1–R7)** | **8** | Cumple los 7 requisitos sin errores en ejecución |
| 2 | **Calidad y organización del código (R8)** | **3** | Estructura por carpetas, widgets reutilizables, nombres claros, `flutter analyze` sin advertencias, pantallas `< 250` líneas |
| 3 | **Investigación aplicada (`Provider`)** | **5** | Tema implementado y funcional, bien explicado y con `>= 3` fuentes |
| 4 | **Mejoras aportadas (2 PR)** | **5** | 2 PR reales (1 funcional + 1 de calidad), aprobados y fusionados en repos de compañeros |
| 5 | **Flujo Git y revisión de código** | **3** | Ramas `feature/` o `fix/`, Conventional Commits, Issues vinculados (`Closes #n`), `>= 2` comentarios útiles propios por PR revisado |
| 6 | **README.md (Anexo A)** | **3** | Incluye los 10 apartados obligatorios, capturas reales e investigación |
| 7 | **Informe PDF de evidencias (Anexo B)** | **3** | Todas las secciones del Anexo B, capturas legibles y **Declaración de IA firmada** *(sin declaración firmada, criterio 7 = Insuficiente)* |
| | **TOTAL** | **30** | |

---

## 2. Entregable A — Repositorio Público en GitHub (`geo_explore`)

- Debe ser **público**, con los 2 compañeros agregados en **Settings → Collaborators** y enlace enviado al docente.
- Contiene únicamente el proyecto Flutter limpio (`lib/`, `test/`, `docs/screenshots/`, `.gitignore` de Flutter, `pubspec.yaml`, `README.md`), `>= 15` commits propios en `main` y los 2 PR recibidos fusionados.
- **No aceptar commits en `main` posteriores a la fecha/hora de entrega.**

---

## 3. Entregable B — `README.md` de `geo_explore` (Anexo A: 10 Apartados)

Debe incluir como mínimo:
1. Nombre y descripción breve de la app (1–2 líneas).
2. Datos del autor: nombre, usuario GitHub (`@JoseChiribogaMite`), asignatura, docente (Gregorio Cruz) y colaboradores.
3. Capturas de las pantallas principales (`docs/screenshots/`).
4. Funcionalidades implementadas.
5. Tecnologías y paquetes utilizados (versiones reales de `pubspec.yaml`/`pubspec.lock`).
6. Instrucciones para clonar y ejecutar (`git clone`, `flutter pub get`, `flutter run`, `flutter analyze`, `flutter test`).
7. Investigación aplicada (`Provider`): problema que resuelve, instalación/configuración, fragmento explicado, dificultades y `>= 3` fuentes.
8. Colaboración: tabla de rotación, PR recibidos y autores.
9. Uso de IA: resumen veraz de la declaración.
10. Enlaces al APK en Releases o video demo.

*(Plantilla base disponible en [`Actividad_int_1/readme_app_actint1.md`](../../Actividad_int_1/readme_app_actint1.md)).*

---

## 4. Entregable C — Evidencia de Ejecución (APK o Video)

- **Opción 1:** `app-release.apk` (`flutter build apk --release`) publicado en **GitHub Releases** (tag `v1.0.0`) con enlace en `README.md` y PDF.
- **Opción 2:** Video de **2 a 3 minutos** recorriendo todas las pantallas, consulta API, búsqueda validada, estados de carga/error con reintento y persistencia tras cerrar/reabrir la app.

---

## 5. Entregable D — Informe Individual en PDF (Anexo B)

- **Nombre sugerido:** `AI_Chiriboga_Josue.pdf` (formato `AI_Apellido_Nombre.pdf`).
- **Extensión:** **8 a 15 páginas**.
- **Entrega:** Un solo archivo PDF subido al aula virtual (el código se revisa desde GitHub).
- **Regla de capturas:** Todas deben ser legibles, llevar **pie de figura explicativo** y, en capturas de GitHub, mostrar el **usuario de GitHub y la fecha**.

### Secciones obligatorias (11 secciones + Declaración IA al final):
1. Portada (logo Ecotec, asignatura, "Actividad Integradora", estudiante, docente Gregorio Cruz, fecha).
2. Datos del equipo (nombres, usuarios GitHub, URLs de repositorios y tabla de rotación A/B/C).
3. Descripción de GeoExplore, API utilizada y técnica investigada (`Provider`).
4. Evidencia de funcionamiento (pantallas principales + carga + error + persistencia tras cerrar y reabrir).
5. Evidencia de colaboración en repo propio (`Settings → Collaborators`, los 2 PR recibidos con `>= 2` comentarios de revisión y merge, `Insights → Contributors`, `Insights → Network`).
6. Evidencia de aportes en repos ajenos (2 Issues abiertos, 2 PR enviados con descripción, archivos cambiados, capturas antes/después y estado `Merged`).
7. Historial de commits (`git log --oneline --graph` o vista de commits en GitHub con `>= 15` commits propios).
8. Investigación: resumen, fragmento de código clave explicado y **fuentes en formato APA** (`>= 3`).
9. Conflictos o dificultades: documentar resolución de al menos 1 conflicto de merge real o configuración de protección de rama `main`, más solución y aprendizaje.
10. Reflexión, conclusiones y autoevaluación con la rúbrica de 30 puntos.
11. Enlaces finales (repositorio, APK/video, PR enviados) + **Declaración de uso de Inteligencia Artificial firmada como última página** (campos: estudiante, Sí/No, herramienta y versión, partes usadas, propósito, 2–3 prompts principales, qué modificó/corrigió/descartó, archivos/commits asistidos, firma y fecha).
