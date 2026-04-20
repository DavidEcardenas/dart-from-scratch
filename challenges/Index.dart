import 'dart:io';
import 'dart:math';

class Challenge1 {
  void run() {
    print(
        "Descripción: En este ejercicio se solicita al usuario un número y eleva este número al cuadrado solo si es positivo.");

    print("Ingrese un número:");
    String? input = stdin.readLineSync();
    if (input != null) {
      int? num = int.tryParse(input);
      if (num != null) {
        if (num > 0)
          print("Resultado: ${num * num}");
        else if (num < 0)
          print("Resultado: Número negativo.");
        else
          print("Resultado: 0");
      } else {
        print("Entrada no válida");
      }
    } else {
      print("Entrada no válida");
    }
  }
}

class Challenge2 {
  void run() {
    print(
        "Descripción: En este ejercicio se solicita al usuario dos números. Si el primero es mayor, devuelva su doble, de lo contrario devuelva el triple del segundo.");
    print("Ingrese el primer número:");
    String? input1 = stdin.readLineSync();
    if (input1 == null) {
      print("Entrada no válida");
      return;
    }

    int? num1 = int.tryParse(input1);
    if (num1 == null) {
      print("Entrada no válida");
      return;
    }

    print("Ingrese el segundo número:");
    String? input2 = stdin.readLineSync();
    if (input2 == null) {
      print("Entrada no válida");
      return;
    }

    int? num2 = int.tryParse(input2);
    if (num2 == null) {
      print("Entrada no válida");
      return;
    }

    if (num1 > num2)
      print("Resultado: ${num1 * 2}");
    else if (num1 < num2)
      print("Resultado: ${num2 * 3}");
    else
      print("Resultado: ${num1 * 2}"); // Si son iguales, doble del primero
  }
}

class Challenge3 {
  void run() {
    print(
        "Descripción: En este ejercicio se pide al usuario un número. Si es positivo, devuelve su raíz cuadrada, de lo contrario, devuelve su cuadrado.");
    print("Ingrese un número:");
    String? input = stdin.readLineSync();
    if (input != null) {
      int? num = int.tryParse(input);
      if (num != null) {
        if (num > 0)
          print("Resultado: ${sqrt(num.toDouble()).toStringAsFixed(2)}");
        else if (num < 0)
          print("Resultado: ${num * num}");
        else
          print("Resultado: 0");
      } else {
        print("Entrada no válida");
      }
    } else {
      print("Entrada no válida");
    }
  }
}

class Challenge4 {
  void run() {
    print(
        "Descripción: En este ejercicio se pide al usuario el radio de un círculo y calcula su perímetro.");
    print("Ingrese el radio del círculo:");
    String? input = stdin.readLineSync();
    if (input != null) {
      double? radio = double.tryParse(input);
      if (radio != null) {
        double perimetro = 2 * pi * radio;
        print("Resultado: ${perimetro.toStringAsFixed(2)}");
      } else {
        print("Entrada no válida");
      }
    } else {
      print("Entrada no válida");
    }
  }
}

class Challenge5 {
  void run() {
    print(
        "Descripción: En este ejercicio se solicita al usuario un número entre 1 y 7 y muestra el día de la semana correspondiente, pero solo considerando los días laborables.");
    print("Ingrese un número del 1 al 7:");
    String? input = stdin.readLineSync();
    if (input != null) {
      int? num = int.tryParse(input);
      if (num != null) {
        switch (num) {
          case 1:
            print("Resultado: Lunes");
            break;
          case 2:
            print("Resultado: Martes");
            break;
          case 3:
            print("Resultado: Miércoles");
            break;
          case 4:
            print("Resultado: Jueves");
            break;
          case 5:
            print("Resultado: Viernes");
            break;
          case 6:
          case 7:
            print("Resultado: Número fuera del rango laboral.");
            break;
          default:
            print("Resultado: Número fuera del rango laboral.");
            break;
        }
      } else {
        print("Entrada no válida");
      }
    } else {
      print("Entrada no válida");
    }
  }
}

class Challenge6 {
  void run() {
    print(
        "Descripción: En este ejercicio se solicita al usuario su salario anual y, si este excede los 12000, muestra el impuesto a pagar que es el 15% del excedente.");
    print("Ingrese su salario anual:");
    String? input = stdin.readLineSync();
    if (input != null) {
      double? salario = double.tryParse(input);
      if (salario != null) {
        if (salario > 12000) {
          double excedente = salario - 12000;
          double impuesto = excedente * 0.15;
          print("Resultado: ${impuesto.toStringAsFixed(0)}");
        } else {
          print("Resultado: No debe impuestos.");
        }
      } else {
        print("Entrada no válida");
      }
    } else {
      print("Entrada no válida");
    }
  }
}

class Challenge7 {
  void run() {
    print(
        "Descripción: En este ejercicio se solicita dos números y muestra el residuo de la división del primero entre el segundo.");
    print("Ingrese el primer número:");
    String? input1 = stdin.readLineSync();
    if (input1 == null) {
      print("Entrada no válida");
      return;
    }

    int? num1 = int.tryParse(input1);
    if (num1 == null) {
      print("Entrada no válida");
      return;
    }

    print("Ingrese el segundo número:");
    String? input2 = stdin.readLineSync();
    if (input2 == null) {
      print("Entrada no válida");
      return;
    }

    int? num2 = int.tryParse(input2);
    if (num2 == null) {
      print("Entrada no válida");
      return;
    }

    if (num2 == 0) {
      print("No se puede dividir por cero");
      return;
    }

    print("Resultado: ${num1 % num2}");
  }
}

class Challenge8 {
  void run() {
    int suma = 0;
    for (int i = 1; i <= 50; i++) {
      if (i % 2 == 0) suma += i;
    }
    print("Resultado: $suma");
  }
}

class Challenge9 {
  void run() {
    print(
        "Descripción: En este ejercicio se solicita al usuario los valores para dos fracciones y muestra la diferencia entre esas fracciones.");
    print("Ingrese el numerador de la primera fracción:");
    String? input1 = stdin.readLineSync();
    if (input1 == null) return;
    int? num1 = int.tryParse(input1);
    if (num1 == null) return;

    print("Ingrese el denominador de la primera fracción:");
    String? input2 = stdin.readLineSync();
    if (input2 == null) return;
    int? den1 = int.tryParse(input2);
    if (den1 == null || den1 == 0) return;

    print("Ingrese el numerador de la segunda fracción:");
    String? input3 = stdin.readLineSync();
    if (input3 == null) return;
    int? num2 = int.tryParse(input3);
    if (num2 == null) return;

    print("Ingrese el denominador de la segunda fracción:");
    String? input4 = stdin.readLineSync();
    if (input4 == null) return;
    int? den2 = int.tryParse(input4);
    if (den2 == null || den2 == 0) return;

    // Calcular diferencia: a/b - c/d = (a*d - c*b)/(b*d)
    int numerador = num1 * den2 - num2 * den1;
    int denominador = den1 * den2;

    // Simplificar
    int mcd = mcdCalc(numerador.abs(), denominador.abs());
    numerador ~/= mcd;
    denominador ~/= mcd;

    if (numerador == 0)
      print("Resultado: 0");
    else if (denominador == 1)
      print("Resultado: $numerador");
    else
      print("Resultado: $numerador/$denominador");
  }

  int mcdCalc(int a, int b) {
    while (b != 0) {
      int temp = b;
      b = a % b;
      a = temp;
    }
    return a;
  }
}

class Challenge10 {
  void run() {
    print(
        "Descripción: En este ejercicio se pide una palabra al usuario y muestra la longitud de esa palabra.");
    print("Ingrese una palabra:");
    String? palabra = stdin.readLineSync();

    if (palabra != null && palabra.isNotEmpty)
      print("Resultado: ${palabra.length}");
    else
      print("Entrada no válida");
  }
}

class Challenge11 {
  void run() {
    print(
        "Descripción: En este ejercicio se pide al usuario cuatro números y muestra el promedio.");
    double suma = 0;
    for (int i = 1; i <= 4; i++) {
      print("Ingrese el número $i:");
      String? input = stdin.readLineSync();
      if (input == null) {
        print("Entrada no válida");
        return;
      }
      double? num = double.tryParse(input);
      if (num != null) {
        suma += num;
      } else {
        print("Entrada no válida");
        return;
      }
    }

    double promedio = suma / 4;
    print("Resultado: ${promedio.toStringAsFixed(0)}");
  }
}

class Challenge12 {
  void run() {
    print(
        "Descripción: En este ejercicio se pide al usuario cinco números y muestra el más pequeño.");
    int? menor;

    for (int i = 1; i <= 5; i++) {
      print("Ingrese el número $i:");
      String? input = stdin.readLineSync();
      if (input == null) {
        print("Entrada no válida");
        return;
      }
      int? num = int.tryParse(input);
      if (num != null) {
        if (menor == null || num < menor) menor = num;
      } else {
        print("Entrada no válida");
        return;
      }
    }

    print("Resultado: $menor");
  }
}

class Challenge13 {
  void run() {
    print(
        "Descripción: En este ejercicio se pide una palabra al usuario y devuelve el número de vocales en esa palabra.");
    print("Ingrese una palabra:");
    String? palabra = stdin.readLineSync();

    if (palabra == null || palabra.isEmpty) {
      print("Entrada no válida");
      return;
    }

    int contador = 0;
    palabra = palabra.toLowerCase();

    for (int i = 0; i < palabra.length; i++) {
      String c = palabra[i];
      if (c == 'a' || c == 'e' || c == 'i' || c == 'o' || c == 'u') contador++;
    }

    print("Resultado: $contador");
  }
}

class Challenge14 {
  void run() {
    print(
        "Descripción: En este ejercicio se pide un número al usuario y devuelve el factorial de ese número.");
    print("Ingrese un número:");
    String? input = stdin.readLineSync();
    if (input != null) {
      int? num = int.tryParse(input);
      if (num != null && num >= 0) {
        int factorial = 1;
        for (int i = 1; i <= num; i++) {
          factorial *= i;
        }
        print("Resultado: $factorial");
      } else {
        print("Entrada no válida o número negativo");
      }
    } else {
      print("Entrada no válida o número negativo");
    }
  }
}

class Challenge15 {
  void run() {
    print(
        "Descripción: En este ejercicio se pide un número al usuario y verifica si está en el rango de 10 a 20 (ambos incluidos).");
    print("Ingrese un número:");
    String? input = stdin.readLineSync();
    if (input != null) {
      int? num = int.tryParse(input);
      if (num != null) {
        if (num >= 10 && num <= 20)
          print("Resultado: Está en el rango.");
        else
          print("Resultado: Fuera del rango.");
      } else {
        print("Entrada no válida");
      }
    } else {
      print("Entrada no válida");
    }
  }
}
