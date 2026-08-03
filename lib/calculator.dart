import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() {
    return _CalculatorScreenState();
  }
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _num1Controller = TextEditingController();
  final _num2Controller = TextEditingController();
  String _result = '';

  void _calculate(String operation) {
    double? num1 = double.tryParse(_num1Controller.text);
    double? num2 = double.tryParse(_num2Controller.text);

    setState(() {
      if (num1 == null || num2 == null) {
        _result = 'Enter valid numbers';
        return;
      }

      double calculatedResult;

      switch (operation) {
        case '+':
          calculatedResult = num1 + num2;
        case '-':
          calculatedResult = num1 - num2;
        case '*':
          calculatedResult = num1 * num2;
        case '/':
          if (num2 == 0) {
            _result = "Cannot divide by zero";
            return;
          }
          calculatedResult = num1 / num2;
        default:
          return;
      }

      if (calculatedResult % 1 == 0) {
        _result = calculatedResult.toInt().toString();
      } else {
        _result = calculatedResult.toString();
      }
    });
  }

  Widget _buildButton(String label, String operation) {
    return ElevatedButton(
      onPressed: () => _calculate(operation),
      child: Text(label, style: const TextStyle(fontSize: 24)),
    );
  }

  @override
  void dispose() {
    _num1Controller.dispose();
    _num2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _num1Controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              decoration: const InputDecoration(labelText: 'Number 1'),
            ),
            TextField(
              controller: _num2Controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              decoration: const InputDecoration(labelText: 'Number 2'),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildButton('+', '+'),
                _buildButton('-', '-'),
                _buildButton('×', '*'),
                _buildButton('÷', '/'),
              ],
            ),
            const SizedBox(height: 30),
            Text(
              _result,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
