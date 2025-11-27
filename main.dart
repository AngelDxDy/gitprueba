// Excepción personalizada
class SaldoInsuficienteException implements Exception {
  final String mensaje;

  SaldoInsuficienteException([this.mensaje = "Saldo insuficiente"]);

  @override
  String toString() => "SaldoInsuficienteException: $mensaje";
}

// Clase Cuenta
class Cuenta {
  double _saldo = 0;

  void depositar(double monto) {
    print("Depositando $monto");
    _saldo += monto;
  }

  void retirar(double monto) {
    print("Retirando $monto");
    if (_saldo < monto) {
      throw SaldoInsuficienteException();
    }
    _saldo -= monto;
  }

  double get saldo => _saldo;
}

// Clase principal 
void main() {
  Cuenta cuenta = Cuenta();

  try {
    cuenta.depositar(2000);
    cuenta.retirar(1000);
    print("Saldo actual: ${cuenta.saldo}");

    cuenta.retirar(1000);
    print("Saldo actual: ${cuenta.saldo}");

    cuenta.retirar(1000); // Aquí debe lanzar la excepción
    print("Saldo actual: ${cuenta.saldo}");

    cuenta.depositar(200);
    cuenta.retirar(100);

  } on SaldoInsuficienteException catch (e, stackTrace) {
    print(e);
    print(stackTrace);
  }
}