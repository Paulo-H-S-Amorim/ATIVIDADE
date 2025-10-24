import 'dart:io';
import 'dart:math';

void main() {
  stdout.write("Digite seu peso (em kg): ");
  double peso = double.parse(stdin.readLineSync()!);

  stdout.write("Digite sua altura (em metros): ");
  double altura = double.parse(stdin.readLineSync()!);

  double imc = peso / pow(altura, 2);

  print("Seu IMC é ${imc.toStringAsFixed(2)}.");

  if (imc < 18.5) {
    print("Você está abaixo do peso.");
  } else if (imc < 24.9) {
    print("Você está com o peso normal.");
  } else if (imc < 29.9) {
    print("Você está com sobrepeso.");
  } else if (imc < 34.9) {
    print("Obesidade Grau I.");
  } else if (imc < 39.9) {
    print("Obesidade Grau II (severa).");
  } else {
    print("Obesidade Grau III (mórbida).");
  }
}
