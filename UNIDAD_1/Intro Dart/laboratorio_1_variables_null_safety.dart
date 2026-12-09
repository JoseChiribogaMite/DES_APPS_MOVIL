// Laboratorio 1: Variables y null safety en Dart
// Ejecuta este archivo con `dart run laboratorio_1_variables_null_safety.dart`.
// Los ejemplos que causarían errores están explicados como comentarios para
// que el resto del programa pueda ejecutarse correctamente.

void mostrarApodoConDefecto(String? apodo) {
  print('Apodo: ${apodo ?? 'Sin apodo'}');
}

void mostrarLongitudSegura(String? apodo) {
  print(apodo?.length);
}

void mostrarApodoConIf(String? apodo) {
  if (apodo != null) {
    print('Tu apodo tiene ${apodo.length} letras');
  } else {
    print('No tienes apodo');
  }
}

void demostrarAsignacionDeTelefono(String? telefono) {
  telefono ??= 'No registrado';
  print(telefono);
}

void mostrarLongitudAfirmada(String? apodo) {
  print(apodo!.length);
}

void imprimirFicha({
  required String universidad,
  required String carrera,
  required String nombre,
  required String? segundoNombre,
  required int edad,
  required double estatura,
  required bool tieneBeca,
  required String? telefono,
}) {
  print('=== Ficha de contacto ===');
  print('Universidad: $universidad');
  print('Carrera: $carrera');
  print('Nombre: $nombre');
  print('Segundo nombre: ${segundoNombre ?? 'No registrado'}');
  print('Letras del segundo nombre: ${segundoNombre?.length ?? 0}');
  print('Edad: $edad años');
  print('Estatura: $estatura m');
  print('Beca: $tieneBeca');
  print('Teléfono: ${telefono ?? 'No registrado'}');
}

void main() {
  // A1. Una variable se declara indicando tipo, nombre y valor.
  // Estructura: tipo nombre = valor;
  String ejemploA1 = 'Ana';
  print('A1. Variable: $ejemploA1');

  // A2. Tipos básicos: String, int, double y bool.
  print('\nA2. Tipos básicos');
  String nombre = 'Ana';
  int edad = 20;
  double estatura = 1.65;
  bool tieneBeca = false;
  print(nombre);
  print(edad);
  print(estatura);
  print(tieneBeca);

  // A3. Interpolación: $variable inserta el valor dentro del texto.
  print('\nA3. Variables dentro de un texto');
  print('Me llamo $nombre y tengo $edad años');

  // A4. Se puede declarar primero y asignar antes de usar la variable.
  print('\nA4. Declarar y asignar después');
  int edadDeclarada;
  edadDeclarada = 20;
  print(edadDeclarada);
  // Si se imprime antes de asignar un valor, Dart muestra un error.

  // A5. Una variable puede cambiar de valor, pero no de tipo.
  print('\nA5. Cambiar el valor');
  int semestre = 3;
  print(semestre);
  semestre = 4;
  print(semestre);
  // semestre = 'cuarto'; // Error: String no se puede asignar a un int.

  // A6. var deduce el tipo del primer valor y ese tipo queda fijo.
  print('\nA6. Tipo inferido con var');
  var ciudad = 'Guayaquil';
  var habitantes = 2700000;
  print(ciudad.runtimeType);
  print(habitantes.runtimeType);

  // A7. const es conocido desde el código; final se asigna una sola vez.
  print('\nA7. final y const');
  const universidad = 'Ecotec';
  final carrera = 'Software';
  print('$carrera en $universidad');
  // carrera = 'Diseño'; // Error: una variable final no se puede reasignar.

  // A8. Nombres: usa camelCase, sin espacios ni números al inicio.
  // Ejemplos correctos: notaFinal, tieneBeca. Dart distingue nombre de Nombre.
  print('\nA8. Nombres de variables');
  String notaFinal = 'Nombres descriptivos en camelCase';
  print(notaFinal);

  // B1. null significa que no hay un valor.
  // String nombreNulo = null; // Error: String no admite null; debe ser String?.
  print('\nB1. null y null safety');
  print('Dart no permite null en tipos no anulables.');

  // B2. El signo ? permite que la variable contenga un valor o null.
  print('\nB2. Tipo anulable');
  String? apodo;
  print(apodo);
  apodo = 'Gaby';
  print(apodo);

  // B3. No se puede acceder directamente a una propiedad posiblemente nula.
  // print(apodoNulo.length); // Error: apodoNulo podría ser null.

  // B4. ?? usa el valor alternativo cuando la variable es null.
  print('\nB4. Valor por defecto con ??');
  mostrarApodoConDefecto(null);
  mostrarApodoConDefecto('Gaby');

  // B5. ?. accede a una propiedad solo si el valor no es null.
  print('\nB5. Acceso seguro con ?.');
  mostrarLongitudSegura(null);
  mostrarLongitudSegura('Gaby');

  // B6. Un if comprueba que existe un valor antes de usarlo.
  print('\nB6. Comprobar con if');
  mostrarApodoConIf('Gaby');
  mostrarApodoConIf(null);

  // B7. ??= asigna únicamente cuando la variable todavía es null.
  print('\nB7. Asignar solo si está vacío con ??=');
  demostrarAsignacionDeTelefono(null);
  demostrarAsignacionDeTelefono('0991234567');

  // B8. ! afirma que el valor no es null, pero puede causar un error en ejecución.
  print('\nB8. Operador ! (con cuidado)');
  mostrarLongitudAfirmada('Gaby');
  // Si apodoNoNulo fuera null, esta línea causaría un error:
  // print(apodoNoNulo!.length);

  // Reto final. Cambia estos datos por los tuyos si lo necesitas.
  print('\nReto final. Mi ficha de contacto');
  const universidadFicha = 'Ecotec';
  final carreraFicha = 'Software';
  String nombreFicha = 'Ana';
  int edadFicha = 20;
  double estaturaFicha = 1.65;
  bool becaFicha = false;
  String? segundoNombre;
  String? telefono;

  imprimirFicha(
    universidad: universidadFicha,
    carrera: carreraFicha,
    nombre: nombreFicha,
    segundoNombre: segundoNombre,
    edad: edadFicha,
    estatura: estaturaFicha,
    tieneBeca: becaFicha,
    telefono: telefono,
  );
}
