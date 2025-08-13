import 'dart:io';
import 'dart:math';


void main(){
//   //Variables dinamicas = Estas pueden cambiar de valor en cualquier momento estas son tipo dynamic
//   var i = 5;
//   var age = "20";
//   var bool = true;
//   int number = 10;
//   double decimal = 3.14;
//   String name2 = "John smith";

//   //Variables fijas  = Estas no se pueden cambiar de vakor una vez que queden asignadas
//     const pi = 3.14;
//   final String country = "USA";
//   //Tiempo de copilacion: las variables const se definen en tiempo de compilacion y no pueden cambiar
//   //Tiempo de ejecucion: las variables final se definen en tiempo de ejecucion y no pueden cambiar

//   print ('El nombre es $name2, tiene $age años, es de $country y su numero favorito es $number');

//   // Variables de tipo dynamic = Estas pueden cambiar de tipo en cualquier tipo de ejecucion
//   dynamic variable ="Hello";
//   variable = 10;
//   print (variable);



//   //OPERADORES 
//   int a =  20;
//   int b = 5;
//   int suma = a + b; 
//   print("La suma de $a y $b es: $suma");
//   int resta = a - b;
//   print("La resta de $a y $b es: $resta");

//   // Operadores de comparacion 

//   int multiplicacion = a * b;
//   print("La multiplicacion de $a y $b es: $multiplicacion");
//   //int division = a ~/ b; // Division entera
// //print("La division de $a y $b es: $division");
//   double divi = a /b;
//   print(divi);
  
// // Listas: Las listas son colecciones ordenadas de elementos
//   List<String> name = ["Alice ", "Bob", "Charlie"];
//   name.add("David"); // Agregar un elemento a la lista al final
//   print(name);
//  name.remove("Bob"); // Eliminar un elemento de la lista
//   print(name);
//   name.insert(1, "Eve"); // Insertar un elemento en una posicion especifica
//   print(name);


// //Map: son almacenamientos de clave valor 
//   Map<String, int> ages = {
//     "Alice": 30,
//     "Bob": 25,
//     "Charlie": 35
//   };
// // Operaciones con el Map
// ages["David"]=28; // Agregar un nuevo par clave-valor
//   print(ages);
//   ages.remove("Alice"); // Eliminar un par clave-valor
//   print(ages);
//   ages["Charlie"] = 36; // Actualizar el valor de una clave existente
//   print(ages);
 

 //Sets: Elementos unicos
//  Set enteros = {10,52,36,48,75};
//  print (enteros);
//  enteros.add(6);//para agregar un elemento
//  enteros.add(7); 
//   print(enteros);

//   //Operaciones con Sets
//   //Pedir Datos al usuario 
//   print("Ingresa su nonmbre: ");
//   String? name = stdin.readLineSync();
//   print("Hola, $name! Bienvenido al programa, te lo facilita.");
//   print ("Ingresa tu edad: ");
//   int? age = int.tryParse(stdin.readLineSync()?? '0');
//   print("Tu edad es: $age");


  // //Pedir el precio de una prenda
  // print("Ingresa su nonmbre: ");
  // String? names = stdin.readLineSync();
  // print("Hola, $names! Bienvenido al programa, te lo facilita.");
  // print("Ingresa el nombre de la prenda");
  // String? garment = stdin.readLineSync();
  // print("Ingresa el consto de la prenda");
  // double? price = double.tryParse(stdin.readLineSync()?? '0');
  // print("Esta prenda $garment tiene un descuento del 15%.");
  // double discount = price! * 0.15; // Aseguramos que price no sea nulo
  // double finalPrice = price - discount;
  // print("El precio final de la prenda $garment es: \$${finalPrice.toStringAsFixed(2)}");

//pedit datos al usuario 
// print ("Ingresa tu nombre: ");
// String? name = stdin.readLineSync();

// //potencia
// print ("Ingresa un numero: ");
// int? valor1 = int.tryParse(stdin.readLineSync()!);
// print ("Ingresa otro numero: ");
// int? valor2 = int.tryParse(stdin.readLineSync()!);



// // Funciones
// int sumar(int a, int b){
//   return a + b;
// }
// print("digite el primer numero: ");
// int? num1 = int.tryParse(stdin.readLineSync()!);
// print("digite el segundo numero: ");
// int? num2 = int.tryParse(stdin.readLineSync()!);
// int resultado = sumar(num1!, num2!);
// print("La suma de $num1 y $num2 es: $resultado");



// while (true) {
//     print('\n===== MENÚ DE EJERCICIOS =====');
//     print('1. Calcular distancia (MRU)');
//     print('2. Calcular promedio de notas');
//     print('3. Calcular puntaje de equipo de fútbol');
//     print('4. Calcular planilla de empleado');
//     print('5. Calcular hipotenusa de triángulo rectángulo');
//     print('6. Convertir temperatura de Celsius a Fahrenheit');
//     print('7. Salir');
//     stdout.write('Seleccione una opción (1-7): ');
//     String? opcion = stdin.readLineSync();

//     switch (opcion) {
//       case '1':
//         calcularDistancia();
//         break;
//       case '2':
//         calcularPromedioNotas();
//         break;
//       case '3':
//         calcularPuntajeFutbol();
//         break;
//       case '4':
//         calcularPlanillaEmpleado();
//         break;
//       case '5':
//         calcularHipotenusa();
//         break;
//       case '6':
//         convertirTemperatura();
//         break;
//       case '7':
//         print('¡Hasta luego!');
//         return; // Sale del programa
//       default:
//         print('Opción inválida. Intente de nuevo.');
//     }
//   }
// }

// // Ejercicio 1
// void calcularDistancia() {
//   print("Ingrese la velocidad del automóvil (m/s): ");
//   double? velocidad = double.tryParse(stdin.readLineSync()!);
//   print("Ingrese el tiempo de recorrido (s): ");
//   double? tiempo = double.tryParse(stdin.readLineSync()!);
//   if (velocidad != null && tiempo != null) {
//     double distancia = velocidad * tiempo;
//     print("La distancia recorrida por el automóvil es: ${distancia} metros");
//   } else {
//     print("Por favor, ingrese valores válidos.");
//   }
// }

// // Ejercicio 2
// void calcularPromedioNotas() {
//   print("Ingrese la primera nota: ");
//   double? nota1 = double.tryParse(stdin.readLineSync()!);
//   print("Ingrese la segunda nota: ");
//   double? nota2 = double.tryParse(stdin.readLineSync()!);
//   print("Ingrese la tercera nota: ");
//   double? nota3 = double.tryParse(stdin.readLineSync()!);
//   if (nota1 != null && nota2 != null && nota3 != null) {
//     double promedio = (nota1 + nota2 + nota3) / 3;
//     print("El promedio del estudiante es: ${promedio.toStringAsFixed(2)}");
//   } else {
//     print("Por favor, ingrese notas válidas.");
//   }
// }

// // Ejercicio 3
// void calcularPuntajeFutbol() {
//   print("Ingrese el número de partidos ganados: ");
//   int? ganados = int.tryParse(stdin.readLineSync()!);
//   print("Ingrese el número de partidos perdidos: ");
//   int? perdidos = int.tryParse(stdin.readLineSync()!);
//   print("Ingrese el número de partidos empatados: ");
//   int? empatados = int.tryParse(stdin.readLineSync()!);
//   if (ganados != null && perdidos != null && empatados != null) {
//     int puntos = (ganados * 3) + (empatados * 1);
//     print("Partidos ganados: $ganados");
//     print("Partidos perdidos: $perdidos");
//     print("Partidos empatados: $empatados");
//     print("Puntaje total del equipo: $puntos puntos");
//   } else {
//     print("Por favor, ingrese valores válidos.");
//   }
// }

// // Ejercicio 4
// void calcularPlanillaEmpleado() {
//   print("Ingrese el nombre del empleado: ");
//   String? nombre = stdin.readLineSync();
//   print("Ingrese la cantidad de horas laboradas en el mes: ");
//   int? horas = int.tryParse(stdin.readLineSync()!);
//   print("Ingrese la tarifa por hora: ");
//   double? tarifa = double.tryParse(stdin.readLineSync()!);
//   if (nombre != null && horas != null && tarifa != null) {
//     double total = horas * tarifa;
//     print("Nombre del empleado: $nombre");
//     print("Cantidad de horas laboradas: $horas");
//     print("Total devengado: \$${total.toStringAsFixed(2)}");
//   } else {
//     print("Por favor, ingrese valores válidos.");
//   }
// }

// // Ejercicio 5
// void calcularHipotenusa() {
//   print("Ingrese el valor del cateto a: ");
//   double? a = double.tryParse(stdin.readLineSync()!);
//   print("Ingrese el valor del cateto b: ");
//   double? b = double.tryParse(stdin.readLineSync()!);
//   if (a != null && b != null) {
//     double h = sqrt(pow(a, 2) + pow(b, 2));
//     print("La hipotenusa del triángulo rectángulo es: ${h.toStringAsFixed(2)}");
//   } else {
//     print("Por favor, ingrese valores válidos.");
//   }
// }

// // Ejercicio 6
// void convertirTemperatura() {
//   print("Ingrese la temperatura en grados Celsius: ");
//   double? celsius = double.tryParse(stdin.readLineSync()!);
//   if (celsius != null) {
//     double fahrenheit = (celsius * 1.8) + 32;
//     print("La temperatura en grados Fahrenheit es: ${fahrenheit.toStringAsFixed(2)}");
//   } else {
//     print("Por favor, ingrese una temperatura válida.");
//   }


// }

}