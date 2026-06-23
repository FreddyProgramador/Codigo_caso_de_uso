import 'dart:io';
import 'package:dart_application_1/trabajo.dart' show CuentaBancaria;

void main() {
  final cuenta = CuentaBancaria("Maria Garcia", "139340-29203-3020", 500.0);

  print("titular: ${cuenta.titular}");
  print("Numero de cuenta: ${cuenta.numeroCuenta}");
  print("Saldo inicial:  \$${cuenta.saldo.toStringAsFixed(2)}");

  print("-------------depositos------------");
  cuenta.depositar(200.0);
  cuenta.depositar(-50.0);

  print("--------retiros---------");
  cuenta.retirar(100.0);
  cuenta.retirar(10000.0);
  cuenta.retirar(0);

  print("Saldo final: \$${cuenta.saldo.toStringAsFixed(2)}");
}
