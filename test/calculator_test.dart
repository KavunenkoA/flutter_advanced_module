import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Клас калькулятора (з умови)
class Calculator {
  double add(double a, double b) => a + b;
  double subtract(double a, double b) => a - b;
  double multiply(double a, double b) => a * b;
  double divide(double a, double b) {
    if (b == 0) throw ArgumentError('Ділення на нуль');
    return a / b;
  }
}

// Простий віджет для тесту
class CalculatorWidget extends StatefulWidget {
  @override
  _CalculatorWidgetState createState() => _CalculatorWidgetState();
}

class _CalculatorWidgetState extends State<CalculatorWidget> {
  final _aController = TextEditingController();
  final _bController = TextEditingController();
  String _result = '';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            TextField(controller: _aController, key: Key('input_a')),
            TextField(controller: _bController, key: Key('input_b')),
            ElevatedButton(
              onPressed: () {
                final res = Calculator().add(
                  double.parse(_aController.text),
                  double.parse(_bController.text),
                );
                setState(() => _result = res.toString());
              },
              child: Text('Додати'),
            ),
            Text(_result),
          ],
        ),
      ),
    );
  }
}

void main() {
  group('Unit Tests: Calculator', () {
    final calc = Calculator();

    test('Додавання додатних чисел', () => expect(calc.add(2, 3), 5));
    test('Додавання від’ємних чисел', () => expect(calc.add(-2, -3), -5));
    test('Віднімання', () => expect(calc.subtract(10, 4), 6));
    test('Множення', () => expect(calc.multiply(3, 3), 9));
    test('Ділення', () => expect(calc.divide(10, 2), 5));
    test('Ділення на нуль', () => expect(() => calc.divide(5, 0), throwsArgumentError));
  });

  group('Widget Tests: CalculatorWidget', () {
    testWidgets('Перевірка наявності елементів та розрахунку', (tester) async {
      await tester.pumpWidget(CalculatorWidget());

      expect(find.byType(TextField), findsNWidgets(2));
      expect(find.text('Додати'), findsOneWidget);

      await tester.enterText(find.byKey(Key('input_a')), '10');
      await tester.enterText(find.byKey(Key('input_b')), '5');
      await tester.tap(find.text('Додати'));
      await tester.pump();

      expect(find.text('15.0'), findsOneWidget);
    });
  });
}