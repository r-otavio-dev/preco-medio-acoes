import 'package:flutter_test/flutter_test.dart';
import 'package:preco_medio_acoes/calculadora.dart';

void main() {
  test('calcula preço médio e totais corretamente', () {
    final resultado = calcularPrecoMedio(
      cotasAtuais: 100,
      precoAtual: 25.50,
      novasCotas: 50,
      novoPreco: 20,
    );

    expect(resultado.valorAtualInvestido, 2550);
    expect(resultado.valorNovaCompra, 1000);
    expect(resultado.valorTotal, 3550);
    expect(resultado.totalCotas, 150);
    expect(resultado.novoPrecoMedio, closeTo(23.6666667, 0.000001));
    expect(resultado.variacaoPercentual, closeTo(-7.1895425, 0.000001));
  });

  test('rejeita valores não positivos', () {
    expect(
      () => calcularPrecoMedio(cotasAtuais: 0, precoAtual: 10, novasCotas: 1, novoPreco: 10),
      throwsArgumentError,
    );
  });
}
