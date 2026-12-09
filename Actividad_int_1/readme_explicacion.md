# GeoExplore --- Explicación de la Actividad Integradora

> Guía de trabajo basada en el documento **"Actividad Integradora (30
> pts) --- Programación para Dispositivos Móviles"** y en las
> aclaraciones desarrolladas en esta conversación.\
> Proyecto elegido: **GeoExplore --- Explorador de países**.\
> Tecnología: **Flutter, Dart, Git y GitHub**.\
> API sugerida: **REST Countries**.

------------------------------------------------------------------------

## 1. Objetivo de la actividad

Cada estudiante desarrolla individualmente una aplicación Flutter de
nivel intermedio y, en un equipo de tres, colabora en los repositorios
de sus dos compañeros mediante Issues, ramas y Pull Requests (PR).

La aplicación debe consumir una API REST, manejar estado, navegación y
persistencia local, e integrar una técnica investigada de forma
autónoma. La nota final es individual.

### Distribución de la calificación

  ------------------------------------------------------------------------
  Componente                                  Puntos Alcance
  --------------------- ---------------------------- ---------------------
  Aplicación e                                    16 Requisitos técnicos
  investigación                                      R1--R8 e
                                                     investigación
                                                     aplicada

  Colaboración GitHub                              8 Mejoras aportadas
                                                     mediante PR y flujo
                                                     de revisión

  Documentación                                    6 README e informe PDF
                                                     de evidencias

  **Total**                                   **30** 
  ------------------------------------------------------------------------

## 2. Proyecto seleccionado: GeoExplore

GeoExplore será una aplicación móvil para explorar países. Consumirá
información de REST Countries y permitirá consultar datos como bandera,
nombre, capital, región, población, idiomas y monedas, según los campos
disponibles en la API.

### Propuesta de pantallas

![Propuesta visual de las pantallas de
GeoExplore](geoexplore_readme_assets/pantallas_geoexplore.png)

1.  **Inicio / listado:** listado dinámico de países, búsqueda y
    filtros.
2.  **Detalle del país:** información ampliada del país seleccionado.
3.  **Favoritos:** países guardados localmente.
4.  **Pantalla adicional opcional:** puede utilizarse para una función
    complementaria o para demostrar la técnica investigada.

La cuarta pantalla es una propuesta de diseño; el requisito obligatorio
R1 pide al menos tres pantallas: inicio/lista, detalle y una adicional.

## 3. Fase 1 --- Planificación

Antes de programar:

1.  Formar un equipo de tres estudiantes.
2.  Elegir un tema distinto para cada integrante.
3.  Seleccionar la API correspondiente.
4.  Elegir una técnica de investigación no vista en clase; dentro del
    equipo no se repite.
5.  Crear un repositorio público en GitHub.
6.  Agregar a los dos compañeros en **Settings → Collaborators**.
7.  Compartir los enlaces de los repositorios con el docente.

Crear el proyecto desde cero:

``` bash
flutter create geo_explore
cd geo_explore
```

Inicializar Git si el proyecto todavía no está bajo control de
versiones:

``` bash
git init
git add .
git commit -m "chore: create Flutter project"
```

## 4. Fase 2 --- Desarrollo individual: requisitos R1--R8

La aplicación debe cumplir los ocho requisitos mínimos establecidos en
el documento.

  -----------------------------------------------------------------------
  Código                  Requisito               Implementación prevista
                                                  en GeoExplore
  ----------------------- ----------------------- -----------------------
  R1                      Pantallas y navegación  Al menos tres
                                                  pantallas; `Navigator`
                                                  o `go_router`; pasar
                                                  datos entre pantallas.

  R2                      Consumo de API REST     Paquete `http` o `dio`,
                                                  peticiones asíncronas
                                                  con `async/await` y
                                                  manejo de `Future`.

  R3                      Modelos de datos        Clase de país con
                                                  `fromJson` (y `toJson`
                                                  si aplica) y null
                                                  safety.

  R4                      Listas dinámicas        `ListView.builder` o
                                                  `GridView.builder` con
                                                  tarjetas
                                                  personalizadas.

  R5                      Estados de carga y      Indicador de carga,
                          error                   mensaje de error y
                                                  botón de reintento;
                                                  `FutureBuilder` o
                                                  estado propio.

  R6                      Persistencia local      Guardar favoritos o
                                                  preferencias con
                                                  `shared_preferences`,
                                                  `sqflite` o `hive`.

  R7                      Formulario con          `Form` +
                          validación              `TextFormField` y al
                                                  menos dos reglas de
                                                  validación; por
                                                  ejemplo, búsqueda o
                                                  filtro.

  R8                      Organización del código Carpetas `models/`,
                                                  `services/`,
                                                  `screens/`, `widgets/`;
                                                  ninguna pantalla mayor
                                                  a 250 líneas.
  -----------------------------------------------------------------------

### Estructura de carpetas sugerida

``` text
geo_explore/
├── lib/
│   ├── models/
│   ├── services/
│   ├── screens/
│   ├── widgets/
│   ├── providers/       # si la técnica elegida lo requiere
│   └── main.dart
├── test/
├── assets/
├── pubspec.yaml
├── README.md
└── .gitignore
```

Esta estructura es una propuesta de organización. Debe adaptarse a la
tecnología de investigación elegida, sin omitir las carpetas mínimas
exigidas.

### Comportamientos que deben probarse

-   La lista de países carga desde la API.
-   Se puede abrir el detalle de un país desde el listado.
-   La aplicación muestra un indicador mientras carga.
-   Si falla la conexión, muestra un error y permite reintentar.
-   Los favoritos permanecen guardados después de cerrar y abrir la
    aplicación.
-   El formulario de búsqueda aplica al menos dos validaciones.

## 5. Fase 3 --- Investigación técnica adicional

Cada estudiante debe investigar por su cuenta un tema no visto en clase,
implementarlo en la aplicación y explicarlo en el README y en el PDF de
evidencias. Dentro del equipo no se repite el tema.

  -----------------------------------------------------------------------
  Tema disponible en el documento     Resultado mínimo esperado
  ----------------------------------- -----------------------------------
  Provider                            Compartir favoritos o carrito entre
                                      pantallas sin `setState` en
                                      cascada.

  Riverpod                            Compartir estado mediante
                                      Provider/Notifier de Riverpod.

  `go_router`                         Rutas con nombre y parámetros, por
                                      ejemplo `/detalle/:id`.

  `sqflite` o Hive                    CRUD local de al menos una entidad.

  Tema claro/oscuro persistente       Cambiar el tema con un switch y
                                      recordarlo al reabrir.

  Animaciones                         Hero entre lista y detalle más una
                                      animación implícita o explícita.

  Pruebas automatizadas               Tres pruebas unitarias del
                                      modelo/servicio y una prueba de
                                      widget.

  Recursos del dispositivo            Cámara/galería con `image_picker` o
                                      ubicación con `geolocator`,
                                      gestionando permisos.
  -----------------------------------------------------------------------

**Importante:** elegir una técnica que realmente no se haya estudiado en
clases y coordinarla con los compañeros para evitar repetirla. Si el
tema propio no está en la lista, requiere aprobación del docente.

### Qué debe contener la explicación de investigación

1.  Qué problema resuelve.
2.  Cómo se instala y configura.
3.  Fragmento de código clave explicado.
4.  Dificultades encontradas.
5.  Al menos tres fuentes consultadas (documentación oficial, pub.dev,
    artículos o videos).

La tabla de opciones no significa que haya que implementar todas: se
selecciona una técnica de investigación.

## 6. Los 15 commits del repositorio propio

El requisito establece un mínimo de **15 commits en el repositorio
propio**. Los commits deben reflejar avances reales, progresivos y
comprensibles; no deben crearse cambios artificiales para alcanzar el
número.

### Ejemplo de planificación de 15 commits

    N.º Cambio sugerido                       Tipo de mensaje
  ----- ------------------------------------- ------------------
      1 Crear proyecto Flutter                `chore:`
      2 Configurar dependencias               `chore:`
      3 Crear estructura de carpetas          `refactor:`
      4 Crear modelo Country                  `feat:`
      5 Implementar servicio REST Countries   `feat:`
      6 Crear pantalla principal              `feat:`
      7 Crear tarjetas de países              `feat:`
      8 Implementar navegación                `feat:`
      9 Implementar detalle del país          `feat:`
     10 Agregar búsqueda y validaciones       `feat:`
     11 Implementar favoritos                 `feat:`
     12 Agregar persistencia local            `feat:`
     13 Mejorar estados de carga y error      `fix:`
     14 Implementar técnica investigada       `feat:`
     15 Documentar y corregir advertencias    `docs:` / `fix:`

Ejemplo de comandos:

``` bash
git add .
git commit -m "feat: create country data model"

git add .
git commit -m "feat: integrate REST Countries API"

git add .
git commit -m "feat: implement country detail screen"
```

Usar Conventional Commits, por ejemplo: `feat:`, `fix:`, `refactor:`,
`docs:` y `test:`.

**Distinción fundamental:** los 15 commits corresponden al historial de
tu propio repositorio. Los commits que realices en repositorios ajenos
para tus PR son adicionales.

## 7. Fase 4 --- Colaboración entre los tres estudiantes

Cada estudiante agrega a sus dos compañeros como colaboradores y recibe
una mejora de cada uno. A su vez, entrega una mejora funcional al
compañero siguiente y una mejora de calidad al compañero anterior.

### Rotación establecida

  Estudiante   Mejora funcional en   Mejora de calidad en
  ------------ --------------------- ----------------------
  A            B                     C
  B            C                     A
  C            A                     B

![Diagrama de rotación de mejoras entre los
estudiantes](geoexplore_readme_assets/rotacion_colaboracion.png)

Por tanto, cada estudiante realiza **dos aportes en dos repositorios
ajenos diferentes**:

-   Una mejora funcional en el repositorio de un compañero.
-   Una mejora de calidad en el repositorio del otro compañero.

### Diferencia entre los dos tipos de mejora

**Mejora funcional:** agrega una capacidad nueva a la aplicación.
Ejemplos:

-   Búsqueda o filtro nuevo.
-   Pantalla de favoritos.
-   Pull-to-refresh.
-   Paginación.
-   Compartir contenido.
-   Modo offline con caché.

**Mejora de calidad:** mejora el código, la robustez o la experiencia
sin que necesariamente se agregue una función nueva. Ejemplos:

-   Refactorizar un widget repetido en un componente reutilizable.
-   Mejorar el manejo de errores.
-   Agregar pruebas.
-   Mejorar accesibilidad (tamaños, contraste y `Semantics`).
-   Corregir advertencias de `flutter analyze`.

### ¿Cuántos commits se hacen en los repositorios ajenos?

El documento establece **tres commits en cada PR que se aporta**. Como
cada estudiante aporta dos PR:

  Aporte                               Cantidad mínima
  ---------------------------------- -----------------
  PR con mejora funcional                    3 commits
  PR con mejora de calidad                   3 commits
  **Total en repositorios ajenos**       **6 commits**

No son tres compañeros adicionales. Son dos PR, uno dirigido a cada uno
de los otros dos integrantes, con al menos tres commits en cada PR.

### Flujo obligatorio de cada Pull Request

![Flujo general de trabajo de la
actividad](geoexplore_readme_assets/flujo_actividad.png)

1.  Abrir un Issue en el repositorio del compañero.
2.  Crear una rama con el formato `feature/<usuario>-<mejora>` o
    `fix/<usuario>-<mejora>`.
3.  Implementar la mejora.
4.  Realizar al menos tres commits en esa rama/PR.
5.  Hacer push de la rama.
6.  Abrir un Pull Request.
7.  Incluir descripción del cambio, capturas antes/después y
    `Closes #<n>` para vincular el Issue.
8.  Esperar la revisión del propietario.
9.  Si solicita cambios, corregir en la misma rama; el PR se actualiza.
10. El propietario aprueba, fusiona a `main` y cierra el Issue.

Reglas obligatorias:

-   El repositorio debe ser público.
-   No hacer push directo a `main` en un repositorio ajeno.
-   Nadie hace merge de su propio PR.
-   El dueño del repositorio deja al menos dos comentarios de revisión
    con sugerencias concretas antes de aprobar.
-   Los conflictos de merge se resuelven entre los involucrados y se
    documentan en el PDF.

### Qué debes recibir en tu propio repositorio

Debes recibir dos PR:

-   Uno con una mejora funcional.
-   Otro con una mejora de calidad.

Como propietario, debes revisar ambos, dejar al menos dos comentarios
útiles en cada PR, pedir correcciones cuando sea necesario, verificar el
funcionamiento y realizar el merge.

## 8. Fase 5 --- Cierre y entregables

### A. Repositorio público de GitHub

Debe contener:

-   Código fuente de la aplicación.
-   Historial de commits.
-   Issues y PR cerrados/fusionados.
-   Archivo `.gitignore` de Flutter.
-   README.md en la raíz.

### B. README.md del proyecto

El README del código de GeoExplore debe incluir estos diez apartados:

1.  Nombre y descripción de la aplicación.
2.  Datos del autor: nombre, usuario GitHub, asignatura, docente y
    colaboradores.
3.  Capturas de las pantallas principales.
4.  Funcionalidades implementadas.
5.  Tecnologías y paquetes utilizados.
6.  Instrucciones para clonar y ejecutar.
7.  Investigación: tema, aplicación y fuentes consultadas.
8.  Colaboración: PR recibidos y autores.
9.  Uso de IA: resumen de la declaración.
10. Enlaces al APK o video demo.

Este archivo `readme_explicacion.md` es una guía de la actividad; no
reemplaza el README técnico que debe estar en la raíz del repositorio de
la aplicación.

### C. Evidencia de ejecución

Se debe generar una APK en GitHub Releases o grabar un video de 2 a 3
minutos. El recorrido debe mostrar las pantallas, carga, error y
persistencia.

### D. Informe individual en PDF

-   Entre 8 y 15 páginas.
-   Nombre indicado: `AI_Apellido_Nombre.pdf`.
-   Cada captura debe llevar un pie de figura que explique qué
    demuestra.
-   Las capturas deben mostrar el usuario de GitHub del estudiante y la
    fecha.

Contenido mínimo:

1.  Portada: logo Ecotec, asignatura, actividad, estudiante, docente y
    fecha.
2.  Datos del equipo: nombres, usuarios, repositorios y rotación de
    mejoras.
3.  Descripción de GeoExplore, API y técnica investigada.
4.  Evidencia de funcionamiento: pantallas, carga, error y persistencia.
5.  Evidencia de colaboración en el repo propio: colaboradores
    aceptados, dos PR recibidos, comentarios y merge, Insights →
    Contributors y Network.
6.  Evidencia de aportes en repos ajenos: dos Issues, dos PR enviados,
    archivos cambiados, capturas antes/después y estado fusionado.
7.  Historial de commits: `git log --oneline --graph` o vista de commits
    de GitHub.
8.  Investigación: resumen, código clave explicado y fuentes APA.
9.  Conflictos o dificultades: conflicto de merge o problema técnico,
    solución y aprendizaje.
10. Reflexión, conclusiones y autoevaluación.
11. Enlaces al repositorio, APK/video y PR enviados. La declaración de
    IA firmada va al final.

## 9. Declaración de uso de inteligencia artificial

El uso de IA está permitido como apoyo, con declaración. Se puede usar
para explicar errores, entender conceptos, comparar paquetes, sugerir
fuentes, generar fragmentos de código que luego se comprendan y adapten,
o revisar redacción.

No está permitido generar la aplicación completa o la investigación
completa y entregarlas sin comprensión. Tampoco está permitido generar
los comentarios de revisión de los PR: la revisión de los compañeros
debe ser propia.

La declaración debe incluir:

-   Nombre del estudiante.
-   Si usó IA.
-   Herramienta(s) y versión.
-   Partes del trabajo en que la usó.
-   Para qué la usó.
-   Dos o tres prompts principales.
-   Qué modificó, corrigió o descartó.
-   Archivos o commits con código asistido por IA.
-   Firma y fecha.

El estudiante debe poder explicar todo el código y contenido entregado.

## 10. Lista de control personal

### Desarrollo individual

-   [ ] Crear GeoExplore desde cero con Flutter.
-   [ ] Crear repositorio público.
-   [ ] Cumplir R1--R8.
-   [ ] Consumir REST Countries.
-   [ ] Implementar una técnica de investigación no vista en clase.
-   [ ] Documentar la investigación y al menos tres fuentes.
-   [ ] Alcanzar 15 commits propios.
-   [ ] Completar README.md técnico.

### Colaboración

-   [ ] Agregar a los dos compañeros como colaboradores.
-   [ ] Abrir un Issue en cada repositorio ajeno.
-   [ ] Realizar una mejora funcional al primer compañero.
-   [ ] Realizar una mejora de calidad al segundo compañero.
-   [ ] Alcanzar al menos tres commits en cada PR enviado.
-   [ ] Recibir los dos PR de compañeros.
-   [ ] Dejar al menos dos comentarios útiles en cada PR revisado.
-   [ ] Aprobar y fusionar los PR recibidos.

### Entrega

-   [ ] Generar APK o video de 2--3 minutos.
-   [ ] Preparar PDF de evidencias de 8--15 páginas.
-   [ ] Documentar conflicto de merge o protección de `main`.
-   [ ] Incluir declaración de uso de IA firmada.
-   [ ] Subir el PDF al aula virtual.

## 11. Rúbrica: dónde concentrar el esfuerzo

  ------------------------------------------------------------------------
  Criterio                                    Puntos Para alcanzar
                                                     excelente
  --------------------- ---------------------------- ---------------------
  Funcionalidad R1--R7                             8 Cumplir los siete
                                                     requisitos sin
                                                     errores de ejecución.

  Calidad y                                        3 Carpetas, widgets
  organización R8                                    reutilizables,
                                                     nombres claros y
                                                     `flutter analyze` sin
                                                     advertencias.

  Investigación                                    5 Técnica funcional,
  aplicada                                           bien explicada y tres
                                                     o más fuentes.

  Mejoras aportadas                                5 Dos PR reales, uno
                                                     funcional y uno de
                                                     calidad, aprobados y
                                                     fusionados.

  Flujo Git y revisión                             3 Ramas, Conventional
                                                     Commits, Issues
                                                     vinculados y dos o
                                                     más comentarios
                                                     útiles por PR
                                                     revisado.

  README                                           3 Todos los apartados
                                                     del Anexo A, capturas
                                                     e investigación.

  Informe PDF                                      3 Todas las secciones
                                                     del Anexo B, capturas
                                                     legibles y
                                                     declaración de IA.

  **Total**                                   **30** 
  ------------------------------------------------------------------------

## 12. Secuencia de trabajo recomendada para una semana

Esta es una organización práctica sugerida, no un calendario impuesto
por el documento:

  -----------------------------------------------------------------------
  Momento                             Trabajo prioritario
  ----------------------------------- -----------------------------------
  Día 1                               Formar equipo, acordar
                                      tema/API/investigación, crear
                                      repositorio y estructura.

  Días 2--3                           Implementar API, modelos,
                                      pantallas, navegación, formulario y
                                      persistencia.

  Día 4                               Completar investigación, pruebas,
                                      estados de carga/error y commits
                                      propios.

  Día 5                               Abrir Issues, desarrollar las dos
                                      mejoras y enviar los PR.

  Día 6                               Revisar PR recibidos, corregir
                                      observaciones, hacer merges y
                                      documentar.

  Día 7                               Generar APK/video, completar
                                      README, PDF y entregar.
  -----------------------------------------------------------------------

## 13. Aclaraciones clave para evitar errores

  -----------------------------------------------------------------------
  Duda                                Interpretación correcta
  ----------------------------------- -----------------------------------
  ¿El repositorio debe ser público?   Sí.

  ¿GeoExplore es un trabajo           Sí, aunque se desarrolla dentro de
  individual?                         un equipo de tres.

  ¿Cuántos requisitos técnicos hay?   Ocho, R1--R8.

  ¿Cuántos commits en mi repo?        Mínimo 15.

  ¿Debo investigar algo adicional?    Sí, una técnica no vista en clase,
                                      implementada y documentada.

  ¿A cuántos compañeros aporto?       A los otros dos integrantes.

  ¿Cuántas mejoras aporto?            Dos: una funcional y otra de
                                      calidad.

  ¿Cuántos PR envío?                  Dos, uno a cada compañero.

  ¿Cuántos commits por PR?            Mínimo tres en cada uno; seis en
                                      total en repos ajenos.

  ¿Cuántos PR recibo?                 Dos, uno de cada compañero.

  ¿Quién fusiona mis PR?              El propietario del repositorio
                                      receptor.

  ¿Debo entregar PDF?                 Sí, individual, de 8 a 15 páginas.
  -----------------------------------------------------------------------

## 14. Fuentes y referencias

### Documento principal de la actividad

-   Universidad Ecotec. *Actividad Integradora (30 pts) --- Programación
    para Dispositivos Móviles*. Docente: Gregorio Cruz. Documento
    entregado para la actividad.

### Recursos técnicos sugeridos en el documento

-   REST Countries: https://restcountries.com/
-   Flutter: https://docs.flutter.dev/
-   Dart: https://dart.dev/
-   pub.dev: https://pub.dev/
-   Provider: https://pub.dev/packages/provider
-   Riverpod: https://riverpod.dev/
-   go_router: https://pub.dev/packages/go_router
-   sqflite: https://pub.dev/packages/sqflite
-   Hive: https://pub.dev/packages/hive
-   image_picker: https://pub.dev/packages/image_picker
-   geolocator: https://pub.dev/packages/geolocator
-   GitHub Pull Requests: https://docs.github.com/en/pull-requests
-   Conventional Commits: https://www.conventionalcommits.org/

------------------------------------------------------------------------

**Conclusión:** el trabajo no consiste únicamente en desarrollar
GeoExplore y subirlo a GitHub. Debes demostrar desarrollo individual,
investigación aplicada, colaboración real con dos compañeros mediante
dos PR enviados y dos recibidos, historial de commits verificable y
documentación completa. La planificación de commits y tareas de este
archivo es una guía; los requisitos oficiales son los establecidos por
el docente en el documento de la actividad.
