int miMetodo(int a, int b) {
  int c = a ~/ b;  
  return c;
}

void main() {
  try {
    int division = miMetodo(10, 0);
    print(division);
  } on UnsupportedError catch (e, stackTrace) {
    print("Excepción aritmética arrojada:");
    print(stackTrace);
  }
}