package com.mycompany.holamundo;

import java.util.Scanner;

// ==================== Ejercicio 01 ====================
public class Ejercicio01 {
    public static void main(String[] args) {
        System.out.println("Hola Mundo");
    }
}

// ==================== Ejercicio 02 ====================
class Ejercicio02 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Ingrese el primer número: ");
        int num1 = sc.nextInt();
        System.out.print("Ingrese el segundo número: ");
        int num2 = sc.nextInt();
        int suma = num1 + num2;
        System.out.println("La suma es: " + suma);
    }
}

// ==================== Ejercicio 03 ====================
class Ejercicio03 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Ingrese un número: ");
        int num = sc.nextInt();
        if (num % 2 == 0) {
            System.out.println("El número es par");
        } else {
            System.out.println("El número es impar");
        }
    }
}

// ==================== Ejercicio 04 ====================
class Ejercicio04 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Ingrese su edad: ");
        int edad = sc.nextInt();
        if (edad >= 18) {
            System.out.println("Es mayor de edad");
        } else {
            System.out.println("Es menor de edad");
        }
    }
}

// ==================== Ejercicio 05 ====================
class Ejercicio05 {
    public static void main(String[] args) {
        for (int i = 1; i <= 10; i++) {
            System.out.println("Número: " + i);
        }
    }
}

// ==================== Ejercicio 06 ====================
class Ejercicio06 {
    public static void main(String[] args) {
        int suma = 0;
        for (int i = 1; i <= 100; i++) {
            suma += i;
        }
        System.out.println("La suma de 1 a 100 es: " + suma);
    }
}

// ==================== Ejercicio 07 ====================
class Ejercicio07 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Ingrese un número: ");
        int n = sc.nextInt();
        int factorial = 1;
        for (int i = 1; i <= n; i++) {
            factorial *= i;
        }
        System.out.println("El factorial de " + n + " es: " + factorial);
    }
}

// ==================== Ejercicio 08 ====================
class Ejercicio08 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Ingrese un número: ");
        int n = sc.nextInt();
        boolean primo = true;
        if (n <= 1) {
            primo = false;
        } else {
            for (int i = 2; i <= Math.sqrt(n); i++) {
                if (n % i == 0) {
                    primo = false;
                    break;
                }
            }
        }
        System.out.println(primo ? "Es primo" : "No es primo");
    }
}

// ==================== Ejercicio 09 ====================
class Ejercicio09 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Ingrese la tabla que desea: ");
        int n = sc.nextInt();
        for (int i = 1; i <= 10; i++) {
            System.out.println(n + " x " + i + " = " + (n * i));
        }
    }
}

// ==================== Ejercicio 10 ====================
class Ejercicio10 {
    public static void main(String[] args) {
        int a = 0, b = 1;
        System.out.println("Serie de Fibonacci (10 términos):");
        for (int i = 0; i < 10; i++) {
            System.out.print(a + " ");
            int temp = a + b;
            a = b;
            b = temp;
        }
    }
}

// ==================== Ejercicio 11 ====================
class Ejercicio11 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Ingrese una palabra: ");
        String palabra = sc.nextLine();
        String invertida = new StringBuilder(palabra).reverse().toString();
        System.out.println("Invertida: " + invertida);
    }
}

// ==================== Ejercicio 12 ====================
class Ejercicio12 {
    public static void main(String[] args) {
        int[] numeros = {1, 2, 3, 4, 5};
        int suma = 0;
        for (int n : numeros) suma += n;
        System.out.println("Suma del arreglo: " + suma);
    }
}

// ==================== Ejercicio 13 ====================
class Ejercicio13 {
    public static void main(String[] args) {
        int[] numeros = {10, 5, 8, 22, 3};
        int mayor = numeros[0];
        for (int n : numeros) {
            if (n > mayor) mayor = n;
        }
        System.out.println("El mayor es: " + mayor);
    }
}

// ==================== Ejercicio 14 ====================
class Ejercicio14 {
    public static void main(String[] args) {
        String frase = "La programación en Java es divertida";
        int palabras = frase.split(" ").length;
        System.out.println("Cantidad de palabras: " + palabras);
    }
}

// ==================== Ejercicio 15 ====================
class Ejercicio15 {
    public static void main(String[] args) {
        int[][] matriz = {
            {1, 2, 3},
            {4, 5, 6}
        };
        for (int i = 0; i < matriz.length; i++) {
            for (int j = 0; j < matriz[i].length; j++) {
                System.out.print(matriz[i][j] + " ");
            }
            System.out.println();
        }
    }
}

// ==================== Ejercicio 16 ====================
class Ejercicio16 {
    public static void main(String[] args) {
        double radio = 5;
        double area = Math.PI * Math.pow(radio, 2);
        System.out.println("Área del círculo: " + area);
    }
}

// ==================== Ejercicio 17 ====================
class Ejercicio17 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Ingrese una palabra: ");
        String palabra = sc.nextLine().toLowerCase();
        int contador = 0;
        for (char c : palabra.toCharArray()) {
            if ("aeiou".indexOf(c) != -1) contador++;
        }
        System.out.println("Cantidad de vocales: " + contador);
    }
}

// ==================== Ejercicio 18 ====================
class Ejercicio18 {
    public static void main(String[] args) {
        int num = 153, suma = 0, temp = num;
        while (temp > 0) {
            int dig = temp % 10;
            suma += Math.pow(dig, 3);
            temp /= 10;
        }
        System.out.println(num + (suma == num ? " es Armstrong" : " no es Armstrong"));
    }
}

// ==================== Ejercicio 19 ====================
class Ejercicio19 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Ingrese una cadena: ");
        String cadena = sc.nextLine();
        System.out.println("Longitud: " + cadena.length());
    }
}

// ==================== Ejercicio 20 ====================
class Ejercicio20 {
    public static void main(String[] args) {
        for (int i = 10; i >= 1; i--) {
            System.out.println(i);
        }
    }
}

// ==================== Ejercicio 21 ====================
class Ejercicio21 {
    public static void main(String[] args) {
        int sumaPares = 0;
        for (int i = 1; i <= 50; i++) {
            if (i % 2 == 0) sumaPares += i;
        }
        System.out.println("Suma de pares hasta 50: " + sumaPares);
    }
}

// ==================== Ejercicio 22 ====================
class Ejercicio22 {
    public static void main(String[] args) {
        String cadena = "Java";
        System.out.println("Mayúsculas: " + cadena.toUpperCase());
        System.out.println("Minúsculas: " + cadena.toLowerCase());
    }
}

// ==================== Ejercicio 23 ====================
class Ejercicio23 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Ingrese un número decimal: ");
        double num = sc.nextDouble();
        System.out.println("Redondeado: " + Math.round(num));
    }
}

// ==================== Ejercicio 24 ====================
class Ejercicio24 {
    public static void main(String[] args) {
        int[] numeros = {5, 2, 8, 1, 3};
        java.util.Arrays.sort(numeros);
        System.out.println("Ordenado: " + java.util.Arrays.toString(numeros));
    }
}

// ==================== Ejercicio 25 ====================
class Ejercicio25 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Ingrese una frase: ");
        String frase = sc.nextLine();
        System.out.println("¿Contiene 'java'? " + frase.toLowerCase().contains("java"));
    }
}

// ==================== Ejercicio 26 ====================
class Ejercicio26 {
    public static void main(String[] args) {
        int num = 12345, invertido = 0;
        while (num > 0) {
            int dig = num % 10;
            invertido = invertido * 10 + dig;
            num /= 10;
        }
        System.out.println("Número invertido: " + invertido);
    }
}

// ==================== Ejercicio 27 ====================
class Ejercicio27 {
    public static void main(String[] args) {
        String usuario = "admin";
        String clave = "1234";
        Scanner sc = new Scanner(System.in);
        System.out.print("Usuario: ");
        String u = sc.nextLine();
        System.out.print("Contraseña: ");
        String c = sc.nextLine();
        if (u.equals(usuario) && c.equals(clave)) {
            System.out.println("Acceso concedido");
        } else {
            System.out.println("Acceso denegado");
        }
    }
}
