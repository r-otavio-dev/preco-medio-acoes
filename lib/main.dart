import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'calculadora.dart';

void main() => runApp(const PrecoMedioApp());

class PrecoMedioApp extends StatelessWidget {
  const PrecoMedioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Preço Médio de Ações',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F6F8),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE0E4E8)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF1565C0), width: 2),
          ),
        ),
      ),
      home: const CalculadoraPage(),
    );
  }
}

class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key});

  @override
  State<CalculadoraPage> createState() => _CalculadoraPageState();
}

class _CalculadoraPageState extends State<CalculadoraPage> {
  final _formKey = GlobalKey<FormState>();
  final _cotasAtuais = TextEditingController();
  final _precoAtual = TextEditingController();
  final _novasCotas = TextEditingController();
  final _novoPreco = TextEditingController();
  ResultadoPrecoMedio? _resultado;

  double _decimal(String valor) =>
      double.parse(valor.trim().replaceAll('.', '').replaceAll(',', '.'));

  void _calcular() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _resultado = calcularPrecoMedio(
        cotasAtuais: int.parse(_cotasAtuais.text),
        precoAtual: _decimal(_precoAtual.text),
        novasCotas: int.parse(_novasCotas.text),
        novoPreco: _decimal(_novoPreco.text),
      );
    });
  }

  void _limpar() {
    FocusScope.of(context).unfocus();
    for (final controller in [_cotasAtuais, _precoAtual, _novasCotas, _novoPreco]) {
      controller.clear();
    }
    _formKey.currentState?.reset();
    setState(() => _resultado = null);
  }

  String? _validarQuantidade(String? valor) {
    final numero = int.tryParse(valor?.trim() ?? '');
    if (numero == null) return 'Digite uma quantidade inteira';
    if (numero <= 0) return 'A quantidade deve ser maior que zero';
    return null;
  }

  String? _validarPreco(String? valor) {
    if (valor == null || valor.trim().isEmpty) return 'Informe o preço';
    final texto = valor.trim();
    if (!RegExp(r'^\d{1,3}(\.\d{3})*(,\d+)?$|^\d+(,\d+)?$').hasMatch(texto)) {
      return 'Digite um preço válido (ex.: 25,50)';
    }
    final numero = double.tryParse(texto.replaceAll('.', '').replaceAll(',', '.'));
    if (numero == null || numero <= 0) return 'O preço deve ser maior que zero';
    return null;
  }

  String _dinheiro(double valor) {
    final partes = valor.toStringAsFixed(2).split('.');
    final digitos = partes.first;
    final grupos = <String>[];
    for (var fim = digitos.length; fim > 0; fim -= 3) {
      final inicio = fim >= 3 ? fim - 3 : 0;
      grupos.add(digitos.substring(inicio, fim));
    }
    return 'R\$ ${grupos.reversed.join('.')},${partes.last}';
  }

  @override
  void dispose() {
    _cotasAtuais.dispose();
    _precoAtual.dispose();
    _novasCotas.dispose();
    _novoPreco.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preço Médio', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 550),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(Icons.show_chart_rounded, size: 70, color: Color(0xFF1565C0)),
                    const SizedBox(height: 12),
                    const Text('Calculadora de preço médio', textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('Veja como uma nova compra altera o preço médio das suas ações.',
                        textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
                    const SizedBox(height: 28),
                    _titulo(Icons.account_balance_wallet_outlined, 'Posição atual'),
                    const SizedBox(height: 12),
                    _quantidade(_cotasAtuais, 'Quantidade atual de cotas', 'Exemplo: 100'),
                    const SizedBox(height: 14),
                    _preco(_precoAtual, 'Preço médio atual', 'Exemplo: 25,50'),
                    const SizedBox(height: 24),
                    _titulo(Icons.add_shopping_cart_rounded, 'Nova compra'),
                    const SizedBox(height: 12),
                    _quantidade(_novasCotas, 'Quantidade de novas cotas', 'Exemplo: 50'),
                    const SizedBox(height: 14),
                    _preco(_novoPreco, 'Preço por nova cota', 'Exemplo: 20,00'),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: _calcular,
                      icon: const Icon(Icons.calculate_rounded),
                      label: const Text('CALCULAR', style: TextStyle(fontWeight: FontWeight.bold)),
                      style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 17)),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: _limpar,
                      icon: const Icon(Icons.delete_outline_rounded),
                      label: const Text('LIMPAR'),
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15)),
                    ),
                    if (_resultado != null) ...[
                      const SizedBox(height: 28),
                      _cartaoResultado(_resultado!),
                      const SizedBox(height: 14),
                      _cartaoDetalhes(_resultado!),
                    ],
                    const SizedBox(height: 26),
                    const Text(
                      'Esta ferramenta não representa recomendação de investimento.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: Colors.black45),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _titulo(IconData icone, String texto) => Row(children: [
        Icon(icone, color: const Color(0xFF1565C0)),
        const SizedBox(width: 8),
        Text(texto, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ]);

  Widget _quantidade(TextEditingController controller, String label, String hint) =>
      TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        validator: _validarQuantidade,
        decoration: InputDecoration(labelText: label, hintText: hint,
            prefixIcon: const Icon(Icons.numbers_rounded)),
      );

  Widget _preco(TextEditingController controller, String label, String hint) => TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textInputAction: TextInputAction.next,
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9,.]'))],
        validator: _validarPreco,
        decoration: InputDecoration(labelText: label, hintText: hint, prefixText: 'R\$ ',
            prefixIcon: const Icon(Icons.attach_money_rounded)),
      );

  Widget _cartaoResultado(ResultadoPrecoMedio r) {
    final caiu = r.variacaoPercentual < -0.000001;
    final igual = r.variacaoPercentual.abs() <= 0.000001;
    final cor = igual ? Colors.blue : (caiu ? Colors.green : Colors.orange);
    final sinal = r.variacaoPercentual > 0 ? '+' : '';
    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(children: [
          const Text('NOVO PREÇO MÉDIO', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 10),
          Text(_dinheiro(r.novoPrecoMedio), style: TextStyle(fontSize: 34,
              fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary)),
          const SizedBox(height: 12),
          Chip(
            backgroundColor: cor.shade100,
            label: Text('$sinal${r.variacaoPercentual.toStringAsFixed(2).replaceAll('.', ',')}%',
                style: TextStyle(fontWeight: FontWeight.bold, color: cor.shade800)),
          ),
          Text(igual ? 'Seu preço médio não mudou' : caiu
              ? 'Seu preço médio diminuiu' : 'Seu preço médio aumentou',
              style: const TextStyle(color: Colors.black54)),
        ]),
      ),
    );
  }

  Widget _cartaoDetalhes(ResultadoPrecoMedio r) => Card(
        elevation: 0,
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            _linha('Valor já investido', _dinheiro(r.valorAtualInvestido)),
            const Divider(height: 24),
            _linha('Valor da nova compra', _dinheiro(r.valorNovaCompra)),
            const Divider(height: 24),
            _linha('Total de cotas', r.totalCotas.toString()),
            const Divider(height: 24),
            _linha('Total investido', _dinheiro(r.valorTotal), destaque: true),
          ]),
        ),
      );

  Widget _linha(String titulo, String valor, {bool destaque = false}) => Row(children: [
        Expanded(child: Text(titulo, style: TextStyle(
            fontWeight: destaque ? FontWeight.bold : FontWeight.normal, color: Colors.black54))),
        const SizedBox(width: 12),
        Text(valor, style: TextStyle(fontSize: destaque ? 17 : 15,
            fontWeight: FontWeight.bold, color: destaque ? const Color(0xFF1565C0) : Colors.black87)),
      ]);
}
