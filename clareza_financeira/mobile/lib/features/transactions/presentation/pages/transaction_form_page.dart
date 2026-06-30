import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:clareza_financeira/features/categories/domain/entities/category.dart';
import 'package:clareza_financeira/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:clareza_financeira/features/transactions/domain/entities/transaction.dart';
import 'package:clareza_financeira/features/transactions/presentation/providers/transaction_provider.dart';

class TransactionFormPage extends StatefulWidget {
  final Transaction? transaction;
  const TransactionFormPage({super.key, this.transaction});

  @override
  State<TransactionFormPage> createState() => _TransactionFormPageState();
}

class _TransactionFormPageState extends State<TransactionFormPage> {
  final _formKey = GlobalKey<FormState>();

  late String _description;
  late double _amount;
  late DateTime _date;
  late TransactionType _type;
  late String? _categoryId;

  bool get _isEditing => widget.transaction != null;

  @override
  void initState() {
    super.initState();

    _description = widget.transaction?.description ?? '';
    _amount = widget.transaction?.amount ?? 0.0;
    _date = widget.transaction?.date ?? DateTime.now();
    _type = widget.transaction?.type ?? TransactionType.expense;
    _categoryId = widget.transaction?.categoryId;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TransactionProvider>(
        context,
        listen: false,
      ).fetchCategoriesForForm();
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    final provider = Provider.of<TransactionProvider>(context, listen: false);

    final transaction = Transaction(
      id: widget.transaction?.id ?? '', // Ignored on create
      description: _description,
      amount: _amount,
      date: _date,
      type: _type,
      categoryId: _categoryId!,
    );

    final success = _isEditing
        ? await provider.updateTransaction(transaction.id, transaction)
        : await provider.addTransaction(transaction);

    if (success && mounted) {
      // Refresh dashboard data as well
      Provider.of<DashboardProvider>(
        context,
        listen: false,
      ).fetchDashboardData();
      Navigator.of(context).pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Transação salva com sucesso!')));
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage ?? 'Falha ao salvar transação.'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _selectDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null && pickedDate != _date) {
      setState(() {
        _date = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Transação' : 'Nova Transação'),
      ),
      body: Consumer<TransactionProvider>(
        builder: (context, provider, child) {
          final filteredCategories = provider.formCategories
              .where((c) => c.type == _type)
              .toList();

          // If editing, and the original category is of a different type, it might not be in the list
          // So we ensure it's there for the initial value to work.
          if (_isEditing &&
              _categoryId != null &&
              !filteredCategories.any((c) => c.id == _categoryId)) {
            final originalCategory = provider.formCategories.firstWhere(
              (c) => c.id == _categoryId,
              orElse: () => null as Category,
            );
            if (originalCategory != null) {
              // This is a temporary state, if user changes type, it will disappear.
            }
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    initialValue: _description,
                    decoration: const InputDecoration(labelText: 'Descrição'),
                    validator: (value) => (value == null || value.isEmpty)
                        ? 'Descrição é obrigatória'
                        : null,
                    onSaved: (value) => _description = value!,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: _amount.toString(),
                    decoration: const InputDecoration(
                      labelText: 'Valor',
                      prefixText: 'R\$ ',
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (value) {
                      if (value == null ||
                          double.tryParse(value) == null ||
                          double.parse(value) <= 0) {
                        return 'Insira um valor válido.';
                      }
                      return null;
                    },
                    onSaved: (value) => _amount = double.parse(value!),
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    title: const Text('Data'),
                    subtitle: Text(DateFormat.yMd('pt_BR').format(_date)),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: _selectDate,
                  ),
                  const SizedBox(height: 16),
                  SegmentedButton<TransactionType>(
                    segments: const [
                      ButtonSegment(
                        value: TransactionType.expense,
                        label: Text('Despesa'),
                      ),
                      ButtonSegment(
                        value: TransactionType.income,
                        label: Text('Receita'),
                      ),
                    ],
                    selected: {_type},
                    onSelectionChanged: (newSelection) {
                      setState(() {
                        _type = newSelection.first;
                        _categoryId = null; // Reset category selection
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _categoryId,
                    decoration: const InputDecoration(labelText: 'Categoria'),
                    items: filteredCategories.map((Category category) {
                      return DropdownMenuItem<String>(
                        value: category.id,
                        child: Text(category.name),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _categoryId = value;
                      });
                    },
                    validator: (value) =>
                        value == null ? 'Selecione uma categoria' : null,
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Salvar'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
