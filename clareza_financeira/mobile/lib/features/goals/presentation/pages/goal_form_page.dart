import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:clareza_financeira/features/goals/domain/entities/goal.dart';
import 'package:clareza_financeira/features/goals/presentation/providers/goal_provider.dart';

class GoalFormPage extends StatefulWidget {
  final Goal? goal;

  const GoalFormPage({super.key, this.goal});

  @override
  State<GoalFormPage> createState() => _GoalFormPageState();
}

class _GoalFormPageState extends State<GoalFormPage> {
  final _formKey = GlobalKey<FormState>();
  
  late String _name;
  late double _targetAmount;
  late double _currentAmount;
  DateTime? _targetDate;

  bool get _isEditing => widget.goal != null;

  double? _parseAmount(String? value) {
    return double.tryParse((value ?? '').replaceAll(',', '.'));
  }

  @override
  void initState() {
    super.initState();
    _name = widget.goal?.name ?? '';
    _targetAmount = widget.goal?.targetAmount ?? 0.0;
    _currentAmount = widget.goal?.currentAmount ?? 0.0;
    _targetDate = widget.goal?.targetDate;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    final provider = Provider.of<GoalProvider>(context, listen: false);
    
    final goal = Goal(
      id: widget.goal?.id ?? '', // Ignored on create
      name: _name,
      targetAmount: _targetAmount,
      currentAmount: _currentAmount,
      targetDate: _targetDate,
    );

    final success = _isEditing
        ? await provider.updateGoal(goal.id, goal)
        : await provider.addGoal(goal);

    if (success && mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Meta salva com sucesso!')),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage ?? 'Falha ao salvar meta.'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _selectDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _targetDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null && pickedDate != _targetDate) {
      setState(() {
        _targetDate = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Meta' : 'Nova Meta'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(labelText: 'Nome da Meta'),
                validator: (value) => (value == null || value.isEmpty) ? 'O nome é obrigatório' : null,
                onSaved: (value) => _name = value!,
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _targetAmount.toString(),
                decoration: const InputDecoration(labelText: 'Valor Alvo', prefixText: 'R\$ '),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  final amount = _parseAmount(value);
                  if (amount == null || amount <= 0) {
                    return 'Insira um valor válido.';
                  }
                  return null;
                },
                onSaved: (value) => _targetAmount = _parseAmount(value)!,
              ),
               const SizedBox(height: 16),
              TextFormField(
                initialValue: _currentAmount.toString(),
                decoration: const InputDecoration(labelText: 'Valor Atual', prefixText: 'R\$ '),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                 validator: (value) {
                  final amount = _parseAmount(value);
                  if (amount == null || amount < 0) {
                    return 'Insira um valor válido.';
                  }
                  return null;
                },
                onSaved: (value) => _currentAmount = _parseAmount(value)!,
              ),
              const SizedBox(height: 16),
               ListTile(
                title: const Text('Data Alvo (Opcional)'),
                subtitle: Text(_targetDate == null ? 'Não definida' : DateFormat.yMd('pt_BR').format(_targetDate!)),
                trailing: const Icon(Icons.calendar_today),
                onTap: _selectDate,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
