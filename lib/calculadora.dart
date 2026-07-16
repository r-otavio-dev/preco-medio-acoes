class ResultadoPrecoMedio {
  const ResultadoPrecoMedio({
    required this.novoPrecoMedio,
    required this.variacaoPercentual,
    required this.valorAtualInvestido,
    required this.valorNovaCompra,
    required this.valorTotal,
    required this.totalCotas,
  });

  final double novoPrecoMedio;
  final double variacaoPercentual;
  final double valorAtualInvestido;
  final double valorNovaCompra;
  final double valorTotal;
  final int totalCotas;
}

ResultadoPrecoMedio calcularPrecoMedio({
  required int cotasAtuais,
  required double precoAtual,
  required int novasCotas,
  required double novoPreco,
}) {
  if (cotasAtuais <= 0 || novasCotas <= 0) {
    throw ArgumentError('As quantidades devem ser maiores que zero.');
  }
  if (precoAtual <= 0 || novoPreco <= 0) {
    throw ArgumentError('Os preços devem ser maiores que zero.');
  }

  final valorAtual = cotasAtuais * precoAtual;
  final valorCompra = novasCotas * novoPreco;
  final total = valorAtual + valorCompra;
  final quantidadeTotal = cotasAtuais + novasCotas;
  final media = total / quantidadeTotal;

  return ResultadoPrecoMedio(
    novoPrecoMedio: media,
    variacaoPercentual: ((media - precoAtual) / precoAtual) * 100,
    valorAtualInvestido: valorAtual,
    valorNovaCompra: valorCompra,
    valorTotal: total,
    totalCotas: quantidadeTotal,
  );
}
