import 'package:flutter_test/flutter_test.dart';
import 'package:preco_medio_acoes/main.dart';

void main() {
  testWidgets('exibe a calculadora de preço médio', (tester) async {
    await tester.pumpWidget(const PrecoMedioApp());

    expect(find.text('Calculadora de preço médio'), findsOneWidget);
    expect(find.text('CALCULAR'), findsOneWidget);
    expect(find.text('LIMPAR'), findsOneWidget);
  });
}
