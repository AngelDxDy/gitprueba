void main() {
  try {
    List<String> mensajes = ["Primero", "Segundo", "Tercero"];

    for (int i = 0; i <= 3; i++) {
      print(mensajes[i]);
    }
  } on RangeError {
    print("Error: apuntador fuera del rango del arreglo.");
  }
}