import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController _firstController = TextEditingController();
  final TextEditingController _secondController = TextEditingController();

  num _result = 0;

  num get _firstValue => num.tryParse(_firstController.text) ?? 0;
  num get _secondValue => num.tryParse(_secondController.text) ?? 0;

  void _add() => setState(() => _result = _firstValue + _secondValue);
  void _subtract() => setState(() => _result = _firstValue - _secondValue);
  void _multiply() => setState(() => _result = _firstValue * _secondValue);
  void _devide() {
    setState(() {
      final b = _secondValue;
      _result = (b == 0) ? 0 : (_firstValue / b);
    });
  }

  void _reset() {
    setState(() {
      _firstController.clear();
      _secondController.clear();
      _result = 0;
    });
  }

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mini Calculator'), centerTitle: true),

      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 300,
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _firstController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'first number',
                            border: OutlineInputBorder(),
                            filled: true,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                      ),

                      const SizedBox(width: 20),

                      Expanded(
                        child: TextField(
                          controller: _secondController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'second number',
                            border: OutlineInputBorder(),
                            filled: true,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Text(
                      '$_result',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _reset,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey,
                    ),
                    child: Text(
                      'C',
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 26),

            Container(
              width: 200,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blueGrey.shade200,
                borderRadius: BorderRadius.circular(62),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: _add,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                        ),
                        child: Text(
                          '+',
                          style: TextStyle(fontSize: 24, color: Colors.white),
                        ),
                      ),

                      SizedBox(width: 20),

                      ElevatedButton(
                        onPressed: _subtract,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                        ),
                        child: Text(
                          '-',
                          style: TextStyle(fontSize: 24, color: Colors.white),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 6),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: _multiply,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                        ),
                        child: Text(
                          'x',
                          style: TextStyle(fontSize: 24, color: Colors.white),
                        ),
                      ),

                      SizedBox(width: 20),

                      ElevatedButton(
                        onPressed: _devide,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        child: Text(
                          '/',
                          style: TextStyle(fontSize: 24, color: Colors.white),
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
}
