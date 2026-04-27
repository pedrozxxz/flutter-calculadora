import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora SENAI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const CalculadoraScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  // Variáveis para armazenar os valores
  String _display = '0';  // Valor mostrado na tela
  double _primeiroNumero = 0;
  double _segundoNumero = 0;
  String _operacao = '';
  bool _novaEntrada = true;  // Para saber se é um novo número
  
  // Método para adicionar números
  void _adicionarNumero(String numero) {
    setState(() {
      if (_novaEntrada) {
        _display = numero;
        _novaEntrada = false;
      } else {
        _display = _display + numero;
      }
    });
  }
  
  // Método para adicionar ponto decimal
  void _adicionarPonto() {
    setState(() {
      if (!_display.contains('.')) {
        _display = _display + '.';
        _novaEntrada = false;
      }
    });
  }
  
  // Método para escolher a operação
  void _escolherOperacao(String operacao) {
    setState(() {
      _primeiroNumero = double.parse(_display);
      _operacao = operacao;
      _novaEntrada = true;
    });
  }
  
  // Método para calcular o resultado
  void _calcularResultado() {
    setState(() {
      _segundoNumero = double.parse(_display);
      double resultado = 0;
      
      switch (_operacao) {
        case '+':
          resultado = _primeiroNumero + _segundoNumero;
          break;
        case '-':
          resultado = _primeiroNumero - _segundoNumero;
          break;
        case '*':
          resultado = _primeiroNumero * _segundoNumero;
          break;
        case '/':
          if (_segundoNumero != 0) {
            resultado = _primeiroNumero / _segundoNumero;
          } else {
            _display = 'Erro';
            _novaEntrada = true;
            return;
          }
          break;
        default:
          return;
      }
      
      // Formatar o resultado
      if (resultado == resultado.toInt()) {
        _display = resultado.toInt().toString();
      } else {
        _display = resultado.toString();
      }
      _novaEntrada = true;
      _operacao = '';
    });
  }
  
  // Método para limpar tudo
  void _limpar() {
    setState(() {
      _display = '0';
      _primeiroNumero = 0;
      _segundoNumero = 0;
      _operacao = '';
      _novaEntrada = true;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra Superior (AppBar)
      appBar: AppBar(
        title: const Text(
          'Calculadora SENAI',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 10,
      ),
      
      // Corpo da aplicação
      body: Container(
        color: Colors.grey.shade200,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Display da calculadora
            Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Text(
                _display,
                style: const TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            
            const Divider(height: 1),
            
            // Botões da calculadora
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Primeira Row: 7, 8, 9, /
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _criarBotaoNumero('7'),
                      const SizedBox(width: 10),
                      _criarBotaoNumero('8'),
                      const SizedBox(width: 10),
                      _criarBotaoNumero('9'),
                      const SizedBox(width: 10),
                      _criarBotaoOperacao('/'),
                    ],
                  ),
                  
                  const SizedBox(height: 10),
                  
                  // Segunda Row: 4, 5, 6, *
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _criarBotaoNumero('4'),
                      const SizedBox(width: 10),
                      _criarBotaoNumero('5'),
                      const SizedBox(width: 10),
                      _criarBotaoNumero('6'),
                      const SizedBox(width: 10),
                      _criarBotaoOperacao('*'),
                    ],
                  ),
                  
                  const SizedBox(height: 10),
                  
                  // Terceira Row: 1, 2, 3, -
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _criarBotaoNumero('1'),
                      const SizedBox(width: 10),
                      _criarBotaoNumero('2'),
                      const SizedBox(width: 10),
                      _criarBotaoNumero('3'),
                      const SizedBox(width: 10),
                      _criarBotaoOperacao('-'),
                    ],
                  ),
                  
                  const SizedBox(height: 10),
                  
                  // Quarta Row: 0, ., C, +
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _criarBotaoNumero('0'),
                      const SizedBox(width: 10),
                      _criarBotaoPonto(),
                      const SizedBox(width: 10),
                      _criarBotaoLimpar(),
                      const SizedBox(width: 10),
                      _criarBotaoOperacao('+'),
                    ],
                  ),
                  
                  const SizedBox(height: 10),
                  
                  // Quinta Row: Botão = (igual)
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _calcularResultado,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          child: const Text('='),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  // Método para criar botões numéricos
  Widget _criarBotaoNumero(String numero) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () => _adicionarNumero(numero),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          elevation: 3,
        ),
        child: Text(numero),
      ),
    );
  }
  
  // Método para criar botões de operação
  Widget _criarBotaoOperacao(String operacao) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () => _escolherOperacao(operacao),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
          elevation: 3,
        ),
        child: Text(operacao),
      ),
    );
  }
  
  // Método para criar botão de ponto decimal
  Widget _criarBotaoPonto() {
    return Expanded(
      child: ElevatedButton(
        onPressed: _adicionarPonto,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          elevation: 3,
        ),
        child: const Text('.'),
      ),
    );
  }
  
  // Método para criar botão de limpar
  Widget _criarBotaoLimpar() {
    return Expanded(
      child: ElevatedButton(
        onPressed: _limpar,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          elevation: 3,
        ),
        child: const Text('C'),
      ),
    );
  }
}