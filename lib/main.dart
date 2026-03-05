import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  double _firstOperand = 0;
  String _operator = '';
  bool _waitingForSecondOperand = false;

  void _onDigitPressed(String digit) {
    setState(() {
      if (_waitingForSecondOperand) {
        _display = digit;
        _waitingForSecondOperand = false;
      } else {
        _display = _display == '0' ? digit : _display + digit;
      }
    });
  }

  void _onDecimalPressed() {
    setState(() {
      if (_waitingForSecondOperand) {
        _display = '0,';
        _waitingForSecondOperand = false;
        return;
      }
      if (!_display.contains(',')) {
        _display += ',';
      }
    });
  }

  void _onOperatorPressed(String operator) {
    setState(() {
      double currentValue = double.parse(_display.replaceAll(',', '.'));
      if (_operator.isNotEmpty && !_waitingForSecondOperand) {
        _firstOperand = _calculate(_firstOperand, currentValue, _operator);
        _display = _formatResult(_firstOperand);
      } else {
        _firstOperand = currentValue;
      }
      _operator = operator;
      _waitingForSecondOperand = true;
    });
  }

  void _onEqualsPressed() {
    setState(() {
      if (_operator.isEmpty) return;
      double secondOperand = double.parse(_display.replaceAll(',', '.'));
      double result = _calculate(_firstOperand, secondOperand, _operator);
      _display = _formatResult(result);
      _operator = '';
      _waitingForSecondOperand = true;
    });
  }

  double _calculate(double a, double b, String op) {
    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '×':
        return a * b;
      case '÷':
        return b != 0 ? a / b : 0;
      default:
        return b;
    }
  }

  String _formatResult(double value) {
    if (value == value.truncateToDouble()) {
      return value.toInt().toString();
    }
    String result = value.toString();
    // Limitar a 8 decimales
    if (result.contains('.') && result.split('.')[1].length > 8) {
      result = value.toStringAsFixed(8);
    }
    // Remover ceros finales
    result = result.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    return result.replaceAll('.', ',');
  }

  void _onClearPressed() {
    setState(() {
      _display = '0';
      _firstOperand = 0;
      _operator = '';
      _waitingForSecondOperand = false;
    });
  }

  void _onToggleSignPressed() {
    setState(() {
      if (_display != '0') {
        if (_display.startsWith('-')) {
          _display = _display.substring(1);
        } else {
          _display = '-$_display';
        }
      }
    });
  }

  void _onPercentPressed() {
    setState(() {
      double value = double.parse(_display.replaceAll(',', '.'));
      value = value / 100;
      _display = _formatResult(value);
    });
  }

  Widget _buildButton(String text, {Color? color, Color? textColor, int flex = 1}) {
    final bool isOperator = ['÷', '×', '-', '+', '='].contains(text);
    final Color bgColor = color ?? (isOperator ? Colors.orange : const Color(0xFF333333));
    final Color fgColor = textColor ?? (isOperator ? Colors.white : Colors.white);

    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: SizedBox(
          height: 72,
          child: ElevatedButton(
            onPressed: () {
              switch (text) {
                case 'AC':
                  _onClearPressed();
                  break;
                case '+/-':
                  _onToggleSignPressed();
                  break;
                case '%':
                  _onPercentPressed();
                  break;
                case ',':
                  _onDecimalPressed();
                  break;
                case '=':
                  _onEqualsPressed();
                  break;
                case '÷':
                case '×':
                case '-':
                case '+':
                  _onOperatorPressed(text);
                  break;
                default:
                  _onDigitPressed(text);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: bgColor,
              foregroundColor: fgColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(36),
              ),
              textStyle: const TextStyle(fontSize: 28, fontWeight: FontWeight.w400),
              padding: EdgeInsets.zero,
            ),
            child: Text(text),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Ajustar tamaño de fuente según longitud del texto
    double fontSize = 64;
    if (_display.length > 7) fontSize = 48;
    if (_display.length > 10) fontSize = 36;
    if (_display.length > 13) fontSize = 28;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Pantalla del resultado
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Text(
                  _display,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: fontSize,
                    fontWeight: FontWeight.w300,
                  ),
                  maxLines: 1,
                ),
              ),
            ),
            // Botones
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
              child: Column(
                children: [
                  // Fila 1: AC, +/-, %, ÷
                  Row(
                    children: [
                      _buildButton('AC', color: const Color(0xFFA5A5A5), textColor: Colors.black),
                      _buildButton('+/-', color: const Color(0xFFA5A5A5), textColor: Colors.black),
                      _buildButton('%', color: const Color(0xFFA5A5A5), textColor: Colors.black),
                      _buildButton('÷'),
                    ],
                  ),
                  // Fila 2: 7, 8, 9, ×
                  Row(
                    children: [
                      _buildButton('7'),
                      _buildButton('8'),
                      _buildButton('9'),
                      _buildButton('×'),
                    ],
                  ),
                  // Fila 3: 4, 5, 6, -
                  Row(
                    children: [
                      _buildButton('4'),
                      _buildButton('5'),
                      _buildButton('6'),
                      _buildButton('-'),
                    ],
                  ),
                  // Fila 4: 1, 2, 3, +
                  Row(
                    children: [
                      _buildButton('1'),
                      _buildButton('2'),
                      _buildButton('3'),
                      _buildButton('+'),
                    ],
                  ),
                  // Fila 5: 0 (doble), ',', =
                  Row(
                    children: [
                      _buildButton('0', flex: 2),
                      _buildButton(','),
                      _buildButton('='),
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
}
