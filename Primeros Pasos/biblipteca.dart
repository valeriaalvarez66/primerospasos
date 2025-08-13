// Desarrollar una aplicación CRUD en Dart que permita gestionar una colección de libros en unabiblioteca desde la consola. El programa debe permitir agregar, listar, actualizar y eliminar
// libros utilizando:
// ● Listas
// ● Mapas
// ● Ciclos
// ● Estructuras switch-case




import 'dart:io'; //  Necesario para usar stdin y stdout

void main() {
  //  Lista para almacenar los libros (cada libro será un mapa con título, autor y año)
  List<Map<String, dynamic>> biblioteca = [];

  //  Variable para controlar si el usuario quiere salir
  bool salir = false;

  //  Bucle principal que mantiene el menú activo
  while (!salir) {
    // 📋 Menú principal
    print("\n===== MENÚ PRINCIPAL -BIBLIOTECA LA CRESPA =====");
    print("1. Agregar libro");
    print("2. Listar libros");
    print("3. Actualizar libro");
    print("4. Eliminar libro");
    print("5. Salir");
    stdout.write("Seleccione una opción: ");

    //  Leer la opción que ingresa el usuario
    String? opcion = stdin.readLineSync();

    //  Control de opciones con switch-case
    switch (opcion) {
      case '1':
        agregarLibro(biblioteca); // Llama a la función para agregar un libro
        break;
      case '2':
        listarLibros(biblioteca); // Llama a la función para mostrar todos los libros
        break;
      case '3':
        actualizarLibro(biblioteca); // Llama a la función para modificar un libro
        break;
      case '4':
        eliminarLibro(biblioteca); // Llama a la función para borrar un libro
        break;
      case '5':
        print("Saliendo del programa... ¡Hasta luego!");
        salir = true; // 🚪 Cambia a true para salir del bucle
        break;
      default:
        print(" Opción inválida. Intente nuevamente."); // Mensaje de error
    }
  }
}

//  Función para agregar un libro a la biblioteca
void agregarLibro(List<Map<String, dynamic>> biblioteca) {
  stdout.write("Ingrese el título del libro: ");
  String titulo = stdin.readLineSync()!.trim();
  if (titulo.isEmpty) { // Validación: no dejar título vacío
    print(" El título no puede estar vacío.");
    return;
  }

  stdout.write("Ingrese el autor del libro: ");
  String autor = stdin.readLineSync()!.trim();
  if (autor.isEmpty) { // Validación: no dejar autor vacío
    print(" El autor no puede estar vacío.");
    return;
  }

  stdout.write("Ingrese el año de publicación: ");
  String? anioStr = stdin.readLineSync();
  int? anio = int.tryParse(anioStr ?? '');
  if (anio == null || anio <= 0) { // Validación: debe ser un número positivo
    print(" Año inválido.");
    return;
  }

  //  Agregar libro a la lista como un mapa
  biblioteca.add({'titulo': titulo, 'autor': autor, 'anio': anio});
  print(" Libro agregado correctamente.");
}

//  Función para mostrar todos los libros
void listarLibros(List<Map<String, dynamic>> biblioteca) {
  if (biblioteca.isEmpty) { // Si la lista está vacía
    print(" No hay libros registrados.");
    return;
  }

  print("\n===== LISTA DE LIBROS =====");
  for (int i = 0; i < biblioteca.length; i++) {
    // Muestra el índice y los datos del libro
    print(
        "$i. ${biblioteca[i]['titulo']} - ${biblioteca[i]['autor']} (${biblioteca[i]['anio']})");
  }
}

//  Función para actualizar un libro existente
void actualizarLibro(List<Map<String, dynamic>> biblioteca) {
  if (biblioteca.isEmpty) { // Validar si hay libros
    print(" No hay libros para actualizar.");
    return;
  }

  listarLibros(biblioteca); // Mostrar la lista para que el usuario elija
  stdout.write("Ingrese el índice del libro a actualizar: ");
  String? indiceStr = stdin.readLineSync();
  int? indice = int.tryParse(indiceStr ?? '');
  if (indice == null || indice < 0 || indice >= biblioteca.length) { // Validar índice
    print(" Índice inválido.");
    return;
  }

  // Actualizar título (si el usuario escribe algo)
  stdout.write("Nuevo título (deje en blanco para mantener): ");
  String nuevoTitulo = stdin.readLineSync()!.trim();
  if (nuevoTitulo.isNotEmpty) {
    biblioteca[indice]['titulo'] = nuevoTitulo;
  }

  //  Actualizar autor
  stdout.write("Nuevo autor (deje en blanco para mantener): ");
  String nuevoAutor = stdin.readLineSync()!.trim();
  if (nuevoAutor.isNotEmpty) {
    biblioteca[indice]['autor'] = nuevoAutor;
  }

  //  Actualizar año
  stdout.write("Nuevo año (deje en blanco para mantener): ");
  String nuevoAnioStr = stdin.readLineSync()!.trim();
  if (nuevoAnioStr.isNotEmpty) {
    int? nuevoAnio = int.tryParse(nuevoAnioStr);
    if (nuevoAnio != null && nuevoAnio > 0) {
      biblioteca[indice]['anio'] = nuevoAnio;
    } else {
      print(" Año inválido, no se actualizó.");
    }
  }

  print(" Libro actualizado correctamente.");
}

//  Función para eliminar un libro
void eliminarLibro(List<Map<String, dynamic>> biblioteca) {
  if (biblioteca.isEmpty) { // Si no hay libros
    print(" No hay libros para eliminar.");
    return;
  }

  listarLibros(biblioteca); // Mostrar lista
  stdout.write("Ingrese el índice del libro a eliminar: ");
  String? indiceStr = stdin.readLineSync();
  int? indice = int.tryParse(indiceStr ?? '');
  if (indice == null || indice < 0 || indice >= biblioteca.length) { // Validar índice
    print(" Índice inválido.");
    return;
  }

  //  Eliminar el libro por su posición
  biblioteca.removeAt(indice);
  print(" Libro eliminado correctamente.");
}
