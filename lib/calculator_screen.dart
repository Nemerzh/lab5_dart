import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'domain/calc_result.dart';
import 'domain/calculator_engine.dart';
import 'widgets/result_row.dart';

/// Екран калькулятора (відповідає Android CalculatorScreen + ViewModel).
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _numberOfConnectionsController = TextEditingController();
  final _damagesEmergencyController = TextEditingController();
  final _damagesPlannedController = TextEditingController();

  CalcResult? _result;
  String? _error;

  @override
  void dispose() {
    _numberOfConnectionsController.dispose();
    _damagesEmergencyController.dispose();
    _damagesPlannedController.dispose();
    super.dispose();
  }

  void _calculate() {
    final n = int.tryParse(_numberOfConnectionsController.text.trim());
    final de = double.tryParse(_damagesEmergencyController.text.trim().replaceFirst(',', '.'));
    final dp = double.tryParse(_damagesPlannedController.text.trim().replaceFirst(',', '.'));

    if (n == null || de == null || dp == null) {
      setState(() {
        _error = 'Некоректні вхідні дані';
        _result = null;
      });
      return;
    }

    final res = CalculatorEngine.calculate(n, de, dp);
    setState(() {
      _result = res;
      _error = null;
    });
  }

  void _onFieldChange() {
    if (_error != null || _result != null) {
      setState(() {
        _error = null;
        _result = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    const spacing = 12.0;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Розрахунок',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _numberOfConnectionsController,
                onChanged: (_) => _onFieldChange(),
                decoration: const InputDecoration(
                  labelText: "Кількість з'єднань (10 кВ)",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
              const SizedBox(height: spacing),
              TextField(
                controller: _damagesEmergencyController,
                onChanged: (_) => _onFieldChange(),
                decoration: const InputDecoration(
                  labelText: 'Збитки аварійні',
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: spacing),
              TextField(
                controller: _damagesPlannedController,
                onChanged: (_) => _onFieldChange(),
                decoration: const InputDecoration(
                  labelText: 'Збитки планові',
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _calculate,
                child: const Text('Розрахувати'),
              ),
              if (_error != null) ...[
                const SizedBox(height: 16),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              if (_result != null) ...[
                const SizedBox(height: 24),
                Text(
                  '3.1',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                ResultRow(label: 'Ω (single), рік', value: _result!.singleCycleSystemOmega),
                ResultRow(label: 't (single), рік', value: _result!.singleCycleSystemT),
                ResultRow(label: 'k авар. простою', value: _result!.singleCycleKoeffEmergencyDowntime),
                ResultRow(label: 'k план. простою', value: _result!.singleCycleKoeffPlannedDowntime),
                ResultRow(label: 'Ω (two single), рік', value: _result!.twoSingleCycleSystemOmega),
                ResultRow(label: 'Ω (two cycle), рік', value: _result!.twoCycleSystemOmega),
                const SizedBox(height: 16),
                Text(
                  '3.2',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                ResultRow(
                  label: 'E авар. недовідпуск, кВт*год',
                  value: _result!.mathExpectationEmergencyUnderRelease,
                ),
                ResultRow(
                  label: 'E план. недовідпуск, кВт*год',
                  value: _result!.mathExpectationPlannedUnderRelease,
                ),
                ResultRow(label: 'Очікувані втрати, грн', value: _result!.mathExpectationLosses),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
