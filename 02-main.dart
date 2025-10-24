import 'dart:io';

void main() {
  stdout.write("Digite o valor em Reais (BRL): ");
  double valorBRL = double.parse(stdin.readLineSync()!);

  stdout.write("Digite a sigla da moeda para converter (USD, EUR, GBP): ");
  String moeda = stdin.readLineSync()!.toUpperCase();

  double valorConvertido;
  bool moedaValida = true;

  const double usd = 5.40;
  const double eur = 6.51;
  const double gbp = 7.39;

  switch (moeda) {
    case 'USD':
      valorConvertido = valorBRL / usd;
      print(
        "R\$${valorBRL.toStringAsFixed(2)} equivalem a \$${valorConvertido.toStringAsFixed(2)} USD",
      );
      break;
    case 'EUR':
      valorConvertido = valorBRL / eur;
      print(
        "R\$${valorBRL.toStringAsFixed(2)} equivalem a €${valorConvertido.toStringAsFixed(2)} EUR",
      );
      break;
    case 'GBP':
      valorConvertido = valorBRL / gbp;
      print(
        "R\$${valorBRL.toStringAsFixed(2)} equivalem a £${valorConvertido.toStringAsFixed(2)} GBP",
      );
      break;
    default:
      moedaValida = false;
      print("Erro: sigla de moeda inválida! Use apenas USD, EUR ou GBP.");
  }
}
