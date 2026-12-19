# Evaluación Final — Caso Café Raíces (RaícesGo)

> **Material de estudio y repaso.** Consolida las 10 preguntas del examen "Proyecto final: aplicación de aprendizajes" con la respuesta, la explicación técnica y los conceptos clave para aprender.
>
> **Caso de estudio:** "Desarrollo de una app móvil de pedidos con Flutter — Café Raíces S.A.S." (datos ficticios).
> **Examen:** 2 secciones, máximo 10 preguntas, 35 puntos, 120 minutos desde el acceso.
> **Stack del caso:** Flutter + Dart (Sound Null Safety), `http`, `provider`, `shared_preferences`.

---

## Mapa de conceptos (lo que evalúa cada pregunta)

| # | Tema | Error del caso | Concepto clave |
|---|---|---|---|
| 1 | Layout | ListView en blanco | `Expanded` da altura acotada a un `ListView` dentro de un `Column` |
| 2 | Estado del widget | Acceso al producto | `widget.producto` en `State` |
| 3 | Controladores de texto | Valor enviado | `TextEditingController.text` |
| 4 | Provider | App se cerraba al Agregar | `watch` en `build`, `read` en eventos |
| 5 | Null safety | `resumen` no compilaba | `String?` no se asigna a `String` sin manejar `null` |
| 6 | Provider | Carrito vacío | Instancia compartida vs. `CarritoProvider()` nuevo |
| 7 | Validación de negocio | Continuar con carrito vacío | `onPressed: null` deshabilita el botón |
| 8 | Assets | "Unable to load asset" | Declarar `assets/img/` en `pubspec.yaml` |
| 9 | Lógica de acumulación | Total = último precio | `suma +=` en vez de `suma =` |
| 10 | Navegación | Atrás repetía confirmaciones | `popUntil` en vez de `pushNamed` |

---

## Pregunta 1 — Pantalla en blanco: `ListView` dentro de `Column`

**Error:** `Vertical viewport was given unbounded height`.

**Causa:** un `Column` da a sus hijos **altura ilimitada** (deja que sean tan altos como quieran). Un `ListView` es desplazable e intenta ocupar todo el espacio vertical; al no haber límite, Flutter no sabe cuánta altura darle y lanza el error.

**Solución:** envolver el `ListView` en `Expanded`.

```dart
body: Column(
  children: [
    const Text('Nuestro menú'),
    Expanded(
      child: ListView.builder(
        itemCount: productos.length,
        itemBuilder: (context, index) { ... },
      ),
    ),
  ],
),
```

**Para aprender:**
- `Expanded` (y `Flexible`) **solo funcionan dentro de un `Column`/`Row`** y reparten el espacio sobrante.
- Alternativa: `shrinkWrap: true`, pero rompe el *lazy loading* (construye todos los elementos) — no recomendado para listas largas.
- Regla: **lista desplazable dentro de un `Column` → envuélvela en `Expanded` o `Flexible`.**

---

## Pregunta 2 — Acceder al producto desde `_DetalleScreenState`

**Respuesta:** `widget.producto` (opción C).

**Por qué:** en un `StatefulWidget`, la clase `State` accede a los campos del widget mediante la propiedad `widget`. `_DetalleScreenState` extiende `State<DetalleScreen>`, así que `widget` devuelve la instancia de `DetalleScreen` y `widget.producto` devuelve el campo recibido por el constructor.

```dart
Text(widget.producto.descripcion ?? 'Sin descripción'),
```

- `this.producto` ❌ → `this` es el `State`, no el widget; `producto` está en el widget.
- `context.producto` ❌ → `context` es un `BuildContext`, no tiene ese campo.

**Para aprender:** en el `State`, **`widget`** es la referencia al `StatefulWidget` asociado; todo campo declarado en el widget se lee como `widget.campo`.

---

## Pregunta 3 — Valor que recibe la pantalla Confirmación

**Respuesta:** el `String` "María José" (opción A).

**Por qué:** `_nombreController.text` devuelve el texto actual del `TextEditingController`. Al escribir "María José", el controlador guarda ese texto y `.text` lo entrega como `String`. El `arguments:` pasa ese `String`, que en Confirmación se lee con `ModalRoute.of(context)!.settings.arguments`.

- Opción B ❌ → `.text` extrae solo el texto, no el controlador.
- Opción C ❌ → los `TextField` sí guardan el texto en su controlador.

**Para aprender:** un `TextEditingController` mantiene el texto del campo y se accede con `.text`; para escuchar cambios en tiempo real se usa `addListener`.

---

## Pregunta 4 — Error al pulsar "Agregar" en el Catálogo

**Respuesta:** `context.read<CarritoProvider>().agregar(producto);` (opción B).

**Por qué:** `context.watch` **suscribe** al provider y **solo es válido dentro de `build()`**. Usarlo dentro de un `onPressed` (fuera del build) lanza una excepción → la app se cerraba. `context.read` obtiene la **misma instancia sin suscribirse**, que es lo correcto en un evento. Luego `agregar()` llama a `notifyListeners()` y los widgets que sí observan se actualizan solos.

- Opción A ❌ → `agregar` no está en el ámbito del widget; `setState` no es necesario con Provider.
- Opción C ❌ → `CarritoProvider()` crea una **instancia nueva** (carrito vacío), desconectada de la registrada en `main()`.

**Para aprender (regla de oro de Provider):**
- **`watch` → dentro de `build`** (para reconstruir cuando cambia).
- **`read` → en eventos** (`onPressed`, `onTap`, etc.) para actuar sin suscribirse.

---

## Pregunta 5 — La función `resumen` no compilaba

**Respuesta:** `descripcion` es `String?` y no puede asignarse a `String` sin manejar el `null` (opción C).

**Por qué:** en `Producto`, `descripcion` es `final String? descripcion;` (nullable, porque hay productos sin descripción). Con **Sound Null Safety**, `String texto = producto.descripcion;` es un error de compilación: un `String?` no se asigna a un `String`.

- Opción A ❌ → `$texto` sin llaves es válido para una variable simple.
- Opción B ❌ → la interpolación sí permite propiedades, p. ej. `'${producto.nombre}'`.

**Corrección:**

```dart
String resumen(Producto producto) {
  String texto = producto.descripcion ?? 'Sin descripción';
  return '${producto.nombre} - $texto';
}
```

**Para aprender (null safety):**
- `String?` = puede ser `null`; `String` = nunca es `null`.
- Operadores útiles: `??` (valor por defecto), `?.` (acceso seguro), `!` (forzar, **evitar sin validar**), `tryParse`.
- El curso exige **evitar `!` sin validación**.

---

## Pregunta 6 — El carrito aparecía vacío (Etapa 6)

**Fragmento con error:**

```dart
final carrito = CarritoProvider();   // ❌ instancia nueva
```

**Análisis:** `CarritoProvider()` crea una **instancia nueva y vacía** (su lista interna arranca en `[]`). No es el mismo carrito del Catálogo, que obtiene la instancia registrada en `main()` vía `ChangeNotifierProvider`. Por eso el Carrito salía vacío aunque el contador del Catálogo marcara 2 (problema 10 de la Tabla 3).

**Corrección:**

```dart
final carrito = context.watch<CarritoProvider>();
```

Se usa `watch` (no `read`) porque la pantalla debe **reconstruirse cuando cambie** el carrito.

**Efecto:** antes → lista vacía (0 productos); después → muestra Capuchino y Muffin de chocolate (2 productos) y se refresca sola al agregar/quitar.

**Para aprender:**
- **Nunca instancies un provider a mano** (`CarritoProvider()`) si ya está registrado; usa `context.watch`/`context.read` para obtener **la misma instancia**.
- `ChangeNotifierProvider` + `watch`/`read` es el patrón para **estado compartido entre pantallas**.

---

## Pregunta 7 — "Continuar" con el carrito vacío

**Análisis:** el botón navegaba a `/retiro` aun sin productos, dejando confirmar un pedido vacío (incumple el flujo del caso; problema 15 de la Tabla 3).

**Corrección:**

```dart
ElevatedButton(
  onPressed: carrito.items.isEmpty
      ? null
      : () {
          Navigator.pushNamed(context, '/retiro');
        },
  child: const Text('Continuar'),
),
```

**Efecto:** con carrito vacío el botón aparece **deshabilitado** (gris); al agregar un producto se habilita solo. Esto ocurre porque `watch` suscribe la pantalla al provider: cuando `agregar()` llama a `notifyListeners()`, el widget se reconstruye, reevalúa `isEmpty` y reactiva el botón.

**Para aprender:**
- `onPressed: null` es la forma estándar de **deshabilitar** un botón en Flutter.
- `notifyListeners()` es el mecanismo que **avisa** a los observadores y dispara la reconstrucción.

---

## Pregunta 8 — "Unable to load asset" (Etapa 2)

**Análisis:** el archivo existe en `assets/img/`, pero `pubspec.yaml` solo tenía `uses-material-design: true`. Flutter **solo empaqueta los recursos declarados** en la sección `assets:`; sin esa declaración, `Image.asset()` no encuentra el archivo.

**Corrección en `pubspec.yaml`:**

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/img/
```

**Qué ejecutar después:** `flutter pub get` y **reiniciar** la app (hot restart), porque los assets nuevos no siempre se cargan con hot reload.

**Efecto:** antes → la imagen no cargaba y aparecía el error (problema del 5 de noviembre); después → Flutter empaqueta las imágenes y el Catálogo muestra la foto del capuchino.

**Para aprender:** declarar la **carpeta** (`assets/img/`) incluye todos sus archivos; también se puede listar archivo por archivo.

---

## Pregunta 9 — El total mostraba solo el precio del último producto

**Fragmento con error:**

```dart
double calcularTotal(List<Producto> items) {
  double suma = 0;
  for (final producto in items) {
    suma = producto.precio;   // ❌ reemplaza, no acumula
  }
  return suma;
}
```

**Análisis:** `=` **reemplaza** el valor de `suma` en cada vuelta. Con los datos del ejemplo: 1.ª vuelta → 1.50; 2.ª → 2.25 (borra 1.50); 3.ª → 3.50 (borra 2.25). Resultado: 3.50.

**Corrección:**

```dart
double calcularTotal(List<Producto> items) {
  double suma = 0;
  for (final producto in items) {
    suma += producto.precio;   // ✅ acumula
  }
  return suma;
}
```

**Efecto:** antes → `Total: 3.50`; después → `Total: 7.25` (1.50 + 2.25 + 3.50). El cajero dejaba de cobrar **USD 3.75**. Esto explica la desconfianza del personal: al mostrar un total erróneo, nadie se fiaba de la cifra de la pantalla.

**Para aprender:**
- `suma += x` ≡ `suma = suma + x`.
- Errores de lógica (no de compilación) son los más peligrosos: compilan pero dan resultados **silenciosamente incorrectos**.

---

## Pregunta 10 — "Volver al menú" acumulaba pantallas

**Fragmento con error:**

```dart
onPressed: () {
  Navigator.pushNamed(context, '/');
},
```

**Análisis:** `pushNamed` **empuja** un Catálogo nuevo **sin quitar** las pantallas anteriores. Al terminar el tercer pedido, la pila tiene **13 pantallas**: el Catálogo inicial + 12 más (cada pedido dejó 4: Carrito, Datos de retiro, Confirmación y un Catálogo nuevo).

**Corrección:**

```dart
ElevatedButton(
  onPressed: () {
    Navigator.popUntil(context, (route) => route.isFirst);
  },
  child: const Text('Volver al menú'),
),
```

**Efecto:** antes → el cliente debía pulsar Atrás **doce veces** para deshacer las pantallas apiladas (lo que reporta el caso) y quedar atrapado repasando confirmaciones anteriores (problema 16 de la Tabla 3); después → `popUntil` deja **solo el Catálogo** y una sola pulsación de Atrás sale de la app.

**Para aprender (pila de navegación):**
- `Navigator.push` / `pushNamed` → **agrega** una pantalla arriba.
- `Navigator.pop` → **quita** la pantalla actual.
- `Navigator.popUntil(context, (r) => r.isFirst)` → desapila **hasta la primera ruta**.
- `pushNamedAndRemoveUntil(...)` → vacía la pila y deja una ruta nueva.
- El ciclo correcto de un pedido es: **Catálogo → Detalle → Catálogo → Carrito → Datos de retiro → Confirmación → Catálogo**, dejando solo el Catálogo al final.

---

## Resumen de conceptos clave

- **Layout:** `Expanded`/`Flexible` dan altura acotada a listas dentro de `Column`/`Row`.
- **Estado:** en `State`, los campos del widget se leen con `widget.campo`.
- **Formularios:** `TextEditingController.text` guarda y expone el texto del campo.
- **Provider:** `watch` en `build` (reconstruir), `read` en eventos (actuar); nunca `CarritoProvider()` a mano; `notifyListeners()` avisa los cambios.
- **Null safety:** `String?` ≠ `String`; usar `??`, `?.`, evitar `!` sin validar.
- **Assets:** declarar `assets/img/` en `pubspec.yaml` y ejecutar `flutter pub get`.
- **Lógica:** `+=` acumula; `=` reemplaza (errores silenciosos).
- **Navegación:** `push` agrega, `pop` quita, `popUntil` limpia hasta una ruta.

---

## Relación con los tres niveles del saber

- **Teórico (saber):** conocer los conceptos — `Expanded`, `widget`, null safety, `watch` vs `read`, pila del `Navigator`.
- **Práctico (hacer):** escribir el código corregido y probarlo (DartPad o proyecto Flutter local).
- **Actitudinal (ser):** entender el **porqué del negocio** — un carrito vacío no debe avanzar, un total erróneo genera desconfianza, una app "inestable" pierde clientes que vuelven a WhatsApp.

> **Recuerda:** en la entrega, el código se pega **como texto** (no foto), y el análisis + efecto se escriben en la caja de texto. Si probaste algo, puedes insertar una captura.
