import 'package:clareza_financeira/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:clareza_financeira/features/budgets/domain/entities/budget.dart';
import 'package:clareza_financeira/features/budgets/presentation/providers/budget_provider.dart';
import 'package:clareza_financeira/features/categories/domain/entities/category.dart';

class BudgetFormPage extends StatefulWidget {
  final Budget? budget;

  const BudgetFormPage({super.key, this.budget});

  @override
  State<BudgetFormPage> createState() => _BudgetFormPageState();
}

class _BudgetFormPageState extends State<BudgetFormPage> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedCategoryId;
  double? _limitAmount;
  bool _didFixCategoryMismatch = false;

  bool get _isEditing => widget.budget != null;

  double? _parseAmount(String? value) {
    return double.tryParse((value ?? '').replaceAll(',', '.'));
  }

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _selectedCategoryId = widget.budget!.categoryId;
      _limitAmount = widget.budget!.limitAmount;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<BudgetProvider>(context, listen: false).fetchCategoriesForForm();
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    final provider = Provider.of<BudgetProvider>(context, listen: false);
    final now = DateTime.now();
    Category? selectedCategory;
    for (final category in provider.expenseCategories) {
      if (category.id == _selectedCategoryId) {
        selectedCategory = category;
        break;
      }
    }

    final budget = Budget(
      id: widget.budget?.id ?? '',
      limitAmount: _limitAmount!,
      categoryId: _selectedCategoryId ?? '',
      month: now.month,
      year: now.year,
      spentAmount: widget.budget?.spentAmount ?? 0,
      category: selectedCategory,
    );

    final success = _isEditing ? await provider.updateBudget(budget.id, budget) : await provider.addBudget(budget);

    if (success && mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Orçamento salvo com sucesso!')),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage ?? 'Falha ao salvar orçamento.'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Orçamento' : 'Novo Orçamento'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFBFC), Color(0xFFFFF1F4), Color(0xFFFFFBFC)],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(22.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.premiumGradient,
                          ),
                          child: const Icon(Icons.account_balance_wallet_outlined, color: Colors.white),
                        ),
                        const SizedBox(height: 24),
                        Consumer<BudgetProvider>(
                          builder: (context, provider, child) {
                            final hasSelectedCategory = _selectedCategoryId != null &&
                                provider.expenseCategories.any((category) => category.id == _selectedCategoryId);

                            if (!_didFixCategoryMismatch && _selectedCategoryId != null && !hasSelectedCategory) {
                              _didFixCategoryMismatch = true;
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                if (mounted) {
                                  setState(() {
                                    _selectedCategoryId = null;
                                  });
                                }
                              });
                            }

                            return DropdownButtonFormField<String>(
                              value: _selectedCategoryId,
                              decoration: InputDecoration(
                                labelText: 'Categoria',
                                helperText: provider.expenseCategories.isEmpty
                                    ? 'Opcional. Cadastre categorias de despesa depois.'
                                    : null,
                              ),
                              onChanged: _isEditing
                                  ? null
                                  : (value) {
                                      setState(() {
                                        _selectedCategoryId = value;
                                      });
                                    },
                              items: provider.expenseCategories.map((Category category) {
                                return DropdownMenuItem<String>(
                                  value: category.id,
                                  child: Text(category.name),
                                );
                              }).toList(),
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          initialValue: _limitAmount?.toString(),
                          decoration: const InputDecoration(labelText: 'Valor Limite', prefixText: 'R\$ '),
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          validator: (value) {
                            final amount = _parseAmount(value);
                            if (amount == null || amount <= 0) {
                              return 'Insira um valor válido.';
                            }
                            return null;
                          },
                          onSaved: (value) => _limitAmount = _parseAmount(value)!,
                        ),
                        const SizedBox(height: 28),
                        ElevatedButton(
                          onPressed: _submit,
                          child: const Text('Salvar'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
