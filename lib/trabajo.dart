class CuentaBancaria {
  String _titular;
  String _numeroCuenta;
  double _saldo;

  CuentaBancaria(this._titular, this._numeroCuenta, [this._saldo = 0.0]);
  String get titular => _titular;
  String get numeroCuenta => _numeroCuenta;
  double get saldo => _saldo;

  void depositar(double monto) {
    if (monto > 0) {
      _saldo += monto;
      print("Deposito exitoso. Nuevo saldo: \$${_saldo.toStringAsFixed(2)} ");
    } else {
      print("El monto a depositar debe ser mayor que cero");
    }
  }

  void retirar(double monto) {
    if (monto <= 0) {
      print("El monto a retirar debe ser mayor que cero");
    } else if (monto > _saldo) {
      print("Fondos insuficientes. No se puede realizar el retiro");
    } else {
      _saldo -= monto;
      print("Retiro exitoso. Nuevo saldo:\$${_saldo.toStringAsFixed(2)} ");
    }
  }
}
