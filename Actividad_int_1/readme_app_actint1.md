# GeoExplore — Explorador de países

> **README de trabajo para la Actividad Integradora**  
> Aplicación móvil desarrollada con Flutter y Dart que consulta la API REST Countries para explorar países, consultar información y administrar una lista local de favoritos.

---

## 1. Descripción de la aplicación

**GeoExplore** permite explorar países del mundo mediante información obtenida desde **REST Countries**. El usuario puede consultar un listado dinámico, buscar países por nombre, abrir una vista de detalle y guardar o quitar países de favoritos. La aplicación contempla estados de carga, error, resultados vacíos y reintento.

**Objetivo:** aplicar consumo de servicios REST, modelado JSON, navegación entre pantallas, gestión de estado, persistencia local y colaboración mediante Git y GitHub.

## 2. Datos del autor y del equipo

Completar antes de entregar:

| Campo | Información |
|---|---|
| Estudiante | [Nombre y apellido] |
| Usuario de GitHub | [@usuario] |
| Repositorio | [URL del repositorio público] |
| Asignatura | Programación para Dispositivos Móviles (Programación IV) |
| Institución | Universidad Ecotec |
| Docente | Gregorio Cruz |
| Integrante 2 | [Nombre — usuario GitHub] |
| Integrante 3 | [Nombre — usuario GitHub] |

## 3. Capturas de pantalla

Agregar las capturas reales en `docs/screenshots/` y actualizar las rutas. No dejar imágenes de ejemplo en la entrega final.

| Pantalla / estado | Captura |
|---|---|
| Explorador / listado de países | `docs/screenshots/explorador.png` |
| Búsqueda y validación | `docs/screenshots/busqueda.png` |
| Detalle del país | `docs/screenshots/detalle.png` |
| Favoritos | `docs/screenshots/favoritos.png` |
| Estado de carga | `docs/screenshots/cargando.png` |
| Estado de error y reintento | `docs/screenshots/error.png` |
| Persistencia después de reiniciar | `docs/screenshots/persistencia.png` |

## 4. Funcionalidades

- [ ] Consultar países desde REST Countries.
- [ ] Mostrar países en una lista dinámica con `ListView.builder` o `GridView.builder`.
- [ ] Mostrar bandera, nombre y datos resumidos de cada país.
- [ ] Buscar países por nombre mediante un formulario validado.
- [ ] Validar que la búsqueda no esté vacía y tenga al menos dos caracteres (ajustar si se define otra regla).
- [ ] Navegar desde el listado hasta el detalle y transferir el país seleccionado.
- [ ] Agregar y quitar países de favoritos.
- [ ] Compartir el estado de favoritos entre pantallas con Provider.
- [ ] Guardar los códigos de países favoritos localmente con `shared_preferences`.
- [ ] Mostrar indicadores de carga, errores, resultados vacíos y una acción para reintentar.
- [ ] Mantener una interfaz adaptable y componentes reutilizables.

## 5. Requisitos técnicos de la actividad

| Requisito | Implementación prevista | Evidencia que se debe comprobar |
|---|---|---|
| R1. Pantallas y navegación | Explorador, detalle y favoritos; `Navigator` o `go_router`; transferencia del país seleccionado. | Navegación funcional entre las tres pantallas. |
| R2. API REST | `http` o `dio`, `async`/`await` y `Future`. | Petición real a REST Countries y respuesta procesada. |
| R3. Modelos | Clase `Country` con `fromJson()` y null safety. | Conversión de JSON a objetos Dart. |
| R4. Listas dinámicas | `ListView.builder` o `GridView.builder` con tarjetas. | Lista generada a partir de la respuesta de la API. |
| R5. Estados | Carga, error, vacío y botón de reintento. | Capturas y prueba de cada estado. |
| R6. Persistencia | `shared_preferences` para almacenar códigos de favoritos. | Cerrar y volver a abrir la app sin perder favoritos. |
| R7. Formulario | `Form` y `TextFormField` con al menos dos reglas. | Mensajes de validación y búsqueda válida. |
| R8. Organización | Carpetas `models/`, `services/`, `screens/`, `widgets/`; pantallas de máximo 250 líneas. | Estructura del proyecto y revisión de archivos. |

## 6. Tecnologías y paquetes

- **Flutter / Dart:** desarrollo de la aplicación móvil.
- **REST Countries API:** fuente externa de información de países. Documentación: <https://restcountries.com/>.
- **http** (o `dio`, elegir uno): solicitudes HTTP.
- **provider:** gestión de estado compartido entre pantallas.
- **shared_preferences:** persistencia sencilla de preferencias y códigos de favoritos.
- **Git y GitHub:** control de versiones y colaboración mediante Issues y Pull Requests.

> Confirmar las versiones instaladas en `pubspec.lock` y reflejarlas aquí al cerrar el proyecto. No declarar paquetes que finalmente no se utilicen.

## 7. Organización propuesta del código

```text
lib/
├── main.dart
├── models/
│   └── country.dart
├── services/
│   └── country_service.dart
├── providers/
│   └── favorites_provider.dart
├── screens/
│   ├── explorer_screen.dart
│   ├── country_detail_screen.dart
│   └── favorites_screen.dart
└── widgets/
    ├── country_card.dart
    ├── search_form.dart
    ├── loading_view.dart
    └── error_view.dart
```

La carpeta `providers/` se añade para mantener separada la gestión de estado. Cada pantalla debe mantenerse por debajo de 250 líneas; extraer widgets o lógica cuando sea necesario.

## 8. Investigación aplicada: gestión de estado con Provider

### Problema que resuelve

Los favoritos se necesitan consultar y modificar desde más de una pantalla. Mantenerlos con estados locales independientes puede provocar duplicación y desincronización. Provider permite exponer un estado compartido y notificar a los widgets que dependen de él.

### Aplicación en GeoExplore

Se implementará un `FavoritesProvider` basado en `ChangeNotifier` que:

1. Mantenga una colección de códigos de países favoritos.
2. Permita consultar si un país es favorito.
3. Agregue o quite un código y notifique los cambios con `notifyListeners()`.
4. Cargue y guarde los códigos mediante `shared_preferences`.
5. Permita que Explorador, Detalle y Favoritos lean o modifiquen el mismo estado.

Provider gestiona el **estado compartido en memoria**; `shared_preferences` conserva los favoritos entre ejecuciones. Son responsabilidades relacionadas, pero diferentes.

### Fragmento ilustrativo

El siguiente fragmento es una guía de implementación, no sustituye el código final ni las pruebas del estudiante:

```dart
class FavoritesProvider extends ChangeNotifier {
  final Set<String> _codes = {};

  bool isFavorite(String code) => _codes.contains(code);

  Future<void> toggleFavorite(String code) async {
    if (!_codes.add(code)) {
      _codes.remove(code);
    }

    // Persistir _codes con SharedPreferences antes de notificar,
    // según el diseño definitivo del método.
    notifyListeners();
  }
}
```

En la versión final se debe completar la carga inicial, la persistencia real, el tratamiento de errores y la sincronización para evitar que una operación asíncrona sobrescriba cambios recientes.

### Instalación y configuración

```bash
flutter pub add provider
flutter pub add shared_preferences
```

Agregar también el paquete HTTP elegido (`http` o `dio`) y ejecutar:

```bash
flutter pub get
```

### Fuentes de investigación

1. Provider — paquete y documentación: <https://pub.dev/packages/provider>
2. Flutter — gestión de estado: <https://docs.flutter.dev/data-and-backend/state-mgmt>
3. shared_preferences — paquete y documentación: <https://pub.dev/packages/shared_preferences>
4. REST Countries — documentación de la API: <https://restcountries.com/>

En la entrega final, explicar qué conceptos se consultaron, qué decisiones se tomaron, qué dificultades aparecieron y cómo se verificó que Provider actualiza las pantallas.

## 9. Instrucciones para clonar y ejecutar

Reemplazar la URL de ejemplo por la URL real del repositorio:

```bash
git clone https://github.com/USUARIO/REPOSITORIO.git
cd REPOSITORIO
flutter pub get
flutter run
```

Para revisar el proyecto antes de entregar:

```bash
flutter analyze
flutter test
```

Registrar los resultados reales. Si todavía no existen pruebas automatizadas, no afirmar que `flutter test` fue superado.

## 10. Colaboración en GitHub

La actividad requiere un repositorio público individual y colaboración en equipos de tres. Cada estudiante debe invitar a sus dos compañeros como colaboradores, recibir una mejora de cada uno y aportar mejoras a los repositorios de ambos.

### Rotación de mejoras

Completar con los nombres reales del equipo, respetando la distribución indicada por el docente:

| Estudiante | Mejora funcional en el repositorio de | Mejora de calidad en el repositorio de |
|---|---|---|
| A: [nombre] | B: [nombre] | C: [nombre] |
| B: [nombre] | C: [nombre] | A: [nombre] |
| C: [nombre] | A: [nombre] | B: [nombre] |

### Registro de Pull Requests

| Repositorio destino | Issue | PR | Tipo de mejora | Autor | Estado |
|---|---|---|---|---|---|
| Compañero A | [#] | [# / URL] | Funcional | [usuario] | [Abierto/Fusionado] |
| Compañero B | [#] | [# / URL] | Calidad | [usuario] | [Abierto/Fusionado] |
| PR recibido 1 | — | [# / URL] | [Descripción] | [autor] | [Estado] |
| PR recibido 2 | — | [# / URL] | [Descripción] | [autor] | [Estado] |

### Reglas de trabajo

- Repositorios públicos; invitar a los dos compañeros desde **Settings → Collaborators**.
- No hacer push directo a `main` en repositorios ajenos: usar Pull Requests.
- Nombrar ramas `feature/<usuario>-<mejora>` o `fix/<usuario>-<mejora>`.
- Usar Conventional Commits: `feat:`, `fix:`, `refactor:`, `docs:` y `test:`.
- Cada PR debe describir el cambio, incluir capturas antes/después y vincular el Issue con `Closes #<n>`.
- El dueño del repositorio debe realizar al menos dos comentarios de revisión con sugerencias concretas antes de aprobar.
- No fusionar el propio PR; el merge lo realiza el dueño del repositorio destino.
- Cumplir el mínimo de 15 commits en el repositorio propio y 3 commits en cada PR aportado.
- Resolver los conflictos entre las personas involucradas y documentar el proceso en el PDF.

## 11. Uso de inteligencia artificial

La actividad permite IA como apoyo siempre que se declare. No se debe entregar una aplicación completa generada por IA ni comentarios de revisión de PR generados por IA. El estudiante debe comprender, adaptar y poder explicar todo el código.

Completar esta sección con el uso real:

- **Herramienta y versión:** [indicar herramienta y versión].
- **Partes en las que se utilizó:** [aprendizaje / fragmentos de código / revisión de redacción / README / otras].
- **Propósito:** [explicar concretamente].
- **Prompts principales:** [incluir 2 o 3 instrucciones representativas].
- **Cambios realizados por el estudiante:** [qué modificó, corrigió o descartó].
- **Archivos o commits afectados:** [rutas y hashes].

La declaración completa debe incluirse, firmada, como última página del PDF individual de evidencias.

## 12. APK o video de demostración

- **APK en GitHub Releases:** [URL cuando esté publicado].
- **Video de demostración de 2 a 3 minutos:** [URL si se elige video].

El recorrido debe mostrar todas las pantallas, consumo de datos, búsqueda, carga/error y persistencia de favoritos.

---

# Plan de ejecución sugerido — 7 días

Este cronograma organiza el trabajo; no reemplaza las cuatro fases establecidas en la guía (planificación, desarrollo individual, colaboración cruzada y cierre).

| Día | Trabajo principal | Resultado verificable |
|---|---|---|
| 1 | Formar equipo, confirmar que el tema no se repite, validar REST Countries, crear repositorio público e invitar colaboradores. | Tema y API confirmados; repo y equipo configurados. |
| 2 | Crear proyecto Flutter, definir carpetas, implementar modelo `Country` y servicio REST. | Consulta de API y conversión JSON probadas. |
| 3 | Implementar explorador, tarjetas dinámicas, detalle y navegación. | R1–R4 implementados. |
| 4 | Implementar búsqueda validada, estados de carga/error/vacío y Provider con persistencia local. | R5–R7 implementados y favoritos persistentes. |
| 5 | Refactorizar pantallas, revisar límite de 250 líneas, ejecutar `flutter analyze`, pruebas y redactar README. | R8 revisado; README y pruebas actualizados. |
| 6 | Abrir Issues y PR en los dos repositorios compañeros; revisar PR recibidos y atender cambios. | Colaboración documentada y PR gestionados. |
| 7 | Generar APK o video, recopilar capturas, completar PDF individual y declaración de IA; revisar enlaces y entregables. | Entrega lista para aula virtual. |

## Lista de verificación final

### Aplicación
- [ ] Proyecto creado desde cero con `flutter create`.
- [ ] R1–R8 comprobados; la app compila y funciona.
- [ ] La API se consulta realmente y se manejan fallos de red.
- [ ] Los favoritos sobreviven al cierre y reapertura de la aplicación.
- [ ] `flutter analyze` revisado y advertencias relevantes corregidas.
- [ ] Ningún archivo de pantalla supera 250 líneas.

### GitHub
- [ ] Repositorio público y enlace enviado al docente.
- [ ] Dos compañeros aceptaron la invitación como colaboradores.
- [ ] Al menos 15 commits en el repositorio propio.
- [ ] Dos Issues abiertos en repositorios de compañeros.
- [ ] Dos PR aportados, cada uno con al menos 3 commits y mejora real.
- [ ] Dos PR recibidos, revisados con al menos dos comentarios útiles antes de aprobar.
- [ ] PR fusionados por el dueño del repositorio; no por su autor.
- [ ] Ramas, commits, Issues y conflictos documentados.

### Documentación y entrega
- [ ] README con los 10 apartados del Anexo A.
- [ ] PDF individual de 8 a 15 páginas según el Anexo B.
- [ ] Capturas legibles con pie de figura y que muestren usuario de GitHub y fecha.
- [ ] Evidencias de app, colaboradores, PR, Insights → Contributors, Insights → Network e historial de commits.
- [ ] Investigación con fragmento explicado y fuentes en formato APA.
- [ ] Reflexión y conclusiones.
- [ ] APK en Releases o video demo de 2 a 3 minutos.
- [ ] Declaración de IA firmada como última página del PDF.
- [ ] Entregar un solo PDF en el aula virtual; el código se revisa desde GitHub.

## Nota sobre el alcance

Este archivo es una plantilla de planificación y README. Los campos entre corchetes, las capturas, los enlaces, los nombres, los PR, los resultados de pruebas y la declaración de IA deben completarse con información real del proyecto. No marcar una funcionalidad como implementada hasta haberla desarrollado y verificado.
