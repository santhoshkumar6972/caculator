import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({Key? key}) : super(key: key);

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  String _previousValue = '';
  String _operation = '';
  bool _shouldResetDisplay = false;

  void _onNumberPressed(String number) {
    setState(() {
      if (_shouldResetDisplay) {
        _display = number;
        _shouldResetDisplay = false;
      } else {
        if (_display == '0') {
          _display = number;
        } else {
          _display += number;
        }
      }
    });
  }

  void _onDecimalPressed() {
    setState(() {
      if (!_display.contains('.')) {
        _display += '.';
        _shouldResetDisplay = false;
      }
    });
  }

  void _onOperationPressed(String operation) {
    final currentValue = double.parse(_display);

    if (_previousValue.isEmpty) {
      _previousValue = _display;
    } else if (!_shouldResetDisplay) {
      final previousValue = double.parse(_previousValue);
      final result = _calculateResult(previousValue, currentValue, _operation);
      _display = _formatResult(result);
      _previousValue = _display;
    }

    _operation = operation;
    _shouldResetDisplay = true;
  }

  void _onEqualsPressed() {
    final currentValue = double.parse(_display);

    if (_previousValue.isNotEmpty && _operation.isNotEmpty) {
      final previousValue = double.parse(_previousValue);
      final result = _calculateResult(previousValue, currentValue, _operation);

      setState(() {
        _display = _formatResult(result);
        _previousValue = '';
        _operation = '';
        _shouldResetDisplay = true;
      });
    }
  }

  void _onClearPressed() {
    setState(() {
      _display = '0';
      _previousValue = '';
      _operation = '';
      _shouldResetDisplay = false;
    });
  }

  void _onSquarePressed() {
    setState(() {
      final currentValue = double.parse(_display);
      final result = currentValue * currentValue;
      _display = _formatResult(result);
      _shouldResetDisplay = true;
    });
  }

  void _onDeletePressed() {
    setState(() {
      if (_display.length > 1) {
        _display = _display.substring(0, _display.length - 1);
      } else {
        _display = '0';
      }
    });
  }

  double _calculateResult(double previous, double current, String operation) {
    switch (operation) {
      case '+':
        return previous + current;
      case '-':
        return previous - current;
      case '×':
        return previous * current;
      case '÷':
        return previous / current;
      case '%':
        return previous % current;
      default:
        return current;
    }
  }

  String _formatResult(double result) {
    if (result == result.toInt()) {
      return result.toInt().toString();
    } else {
      return result.toStringAsFixed(2).replaceAll(RegExp(r'\.?0+$'), '');
    }
  }

  Widget _buildButton(String label,
      {required VoidCallback onPressed,
      Color? backgroundColor,
      Color? textColor}) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? Colors.grey[300],
        foregroundColor: textColor ?? Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Display
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            color: Colors.grey[800],
            child: Text(
              _display,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 56,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          // Buttons
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Row 1: C, DEL, x², %, ÷
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildButton(
                            'C',
                            onPressed: _onClearPressed,
                            backgroundColor:
                                const Color.fromARGB(255, 89, 54, 244),
                            textColor: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            'DEL',
                            onPressed: _onDeletePressed,
                            backgroundColor: Colors.orange,
                            textColor: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            'x²',
                            onPressed: _onSquarePressed,
                            backgroundColor: Colors.green,
                            textColor: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '%',
                            onPressed: () => _onOperationPressed('%'),
                            backgroundColor: Colors.blue,
                            textColor: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '÷',
                            onPressed: () => _onOperationPressed('÷'),
                            backgroundColor: Colors.blue,
                            textColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Row 2: 7, 8, 9, ×
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildButton(
                            '7',
                            onPressed: () => _onNumberPressed('7'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '8',
                            onPressed: () => _onNumberPressed('8'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '9',
                            onPressed: () => _onNumberPressed('9'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '×',
                            onPressed: () => _onOperationPressed('×'),
                            backgroundColor: Colors.blue,
                            textColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Row 3: 4, 5, 6, -
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildButton(
                            '4',
                            onPressed: () => _onNumberPressed('4'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '5',
                            onPressed: () => _onNumberPressed('5'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '6',
                            onPressed: () => _onNumberPressed('6'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '-',
                            onPressed: () => _onOperationPressed('-'),
                            backgroundColor: Colors.blue,
                            textColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Row 4: 1, 2, 3, +
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildButton(
                            '1',
                            onPressed: () => _onNumberPressed('1'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '2',
                            onPressed: () => _onNumberPressed('2'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '3',
                            onPressed: () => _onNumberPressed('3'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '+',
                            onPressed: () => _onOperationPressed('+'),
                            backgroundColor: Colors.blue,
                            textColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Row 5: 0, ., =
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: _buildButton(
                            '0',
                            onPressed: () => _onNumberPressed('0'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '.',
                            onPressed: _onDecimalPressed,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildButton(
                            '=',
                            onPressed: _onEqualsPressed,
                            backgroundColor:
                                const Color.fromARGB(255, 175, 76, 160),
                            textColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
