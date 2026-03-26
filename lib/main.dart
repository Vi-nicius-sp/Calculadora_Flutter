import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora',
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
  String display = '0';
  double? valor1;
  String operacao = '';

  void pressionarNumero(String numero) {
    setState(() {
      if (display == '0') {
        display = numero;
      } else {
        display += numero;
      }
    });
  }

  void escolherOperacao(String op) {
    valor1 = double.tryParse(display);
    operacao = op;
    setState(() {
      display = '0';
    });
  }

  void calcularResultado() {
    double valor2 = double.tryParse(display) ?? 0;
    double resultado = 0;

    switch (operacao) {
      case '+':
        resultado = (valor1 ?? 0) + valor2;
        break;
      case '-':
        resultado = (valor1 ?? 0) - valor2;
        break;
      case '*':
        resultado = (valor1 ?? 0) * valor2;
        break;
      case '/':
        resultado = valor2 != 0 ? (valor1 ?? 0) / valor2 : 0;
        break;
    }

    setState(() {
      display = resultado.toString();
    });
  }

  void limpar() {
    setState(() {
      display = '0';
      valor1 = null;
      operacao = '';
    });
  }

  Widget botao(String texto, {VoidCallback? onPressed}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed: onPressed,
          child: Text(texto, style: const TextStyle(fontSize: 24)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora')),
      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.all(24),
            child: Text(
              display,
              style: const TextStyle(fontSize: 36),
            ),
          ),
          Row(
            children: [
              botao('7', onPressed: () => pressionarNumero('7')),
              botao('8', onPressed: () => pressionarNumero('8')),
              botao('9', onPressed: () => pressionarNumero('9')),
              botao('/', onPressed: () => escolherOperacao('/')),
            ],
          ),
          Row(
            children: [
              botao('4', onPressed: () => pressionarNumero('4')),
              botao('5', onPressed: () => pressionarNumero('5')),
              botao('6', onPressed: () => pressionarNumero('6')),
              botao('*', onPressed: () => escolherOperacao('*')),
            ],
          ),
          Row(
            children: [
              botao('1', onPressed: () => pressionarNumero('1')),
              botao('2', onPressed: () => pressionarNumero('2')),
              botao('3', onPressed: () => pressionarNumero('3')),
              botao('-', onPressed: () => escolherOperacao('-')),
            ],
          ),
          Row(
            children: [
              botao('C', onPressed: limpar),
              botao('0', onPressed: () => pressionarNumero('0')),
              botao('=', onPressed: calcularResultado),
              botao('+', onPressed: () => escolherOperacao('+')),
            ],
          ),
        ],
      ),
    );
  }
}