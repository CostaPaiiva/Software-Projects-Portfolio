import 'package:clareza_financeira/core/theme/app_colors.dart';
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
  bool _didFixCategoryMismatch = false;

  double? _parseAmount(String? value) {
    return double.tryParse((value ?? '').replaceAll(',', '.'));
  }

  @override
  void initState() {
    super.initState();

    _description = widget.transaction?.description ?? '';
    _amount = widget.transaction?.amount ?? 0.0;
    _date = widget.transaction?.date ?? DateTime.now();
    _type = widget.transaction?.type ?? TransactionType.expense;
    _categoryId = widget.transaction?.categoryId;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TransactionProvider>(context, listen: false).fetchCategoriesForForm();
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    final provider = Provider.of<TransactionProvider>(context, listen: false);
    Category? selectedCategory;
    for (final category in provider.formCategories) {
      if (category.id == _categoryId) {
        selectedCategory = category;
        break;
      }
    }

    final transaction = Transaction(
      id: widget.transaction?.id ?? '',
      description: _description,
      amount: _amount,
      date: _date,
      type: _type,
      categoryId: _categoryId ?? '',
      category: selectedCategory,
    );

    final success = _isEditing ? await provider.updateTransaction(transaction.id, transaction) : await provider.addTransaction(transaction);

    if (success && mounted) {
      Provider.of<DashboardProvider>(context, listen: false).fetchDashboardData();
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transacao salva com sucesso!')),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage ?? 'Falha ao salvar transacao.'),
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
        title: Text(_isEditing ? 'Editar Transacao' : 'Nova Transacao'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFBFC), Color(0xFFFFF1F4), Color(0xFFFFFBFC)],
          ),
        ),
        child: Consumer<TransactionProvider>(
          builder: (context, provider, child) {
            final filteredCategories = provider.formCategories.where((c) => c.type == _type).toList();

            if (!_didFixCategoryMismatch &&
                _categoryId != null &&
                !filteredCategories.any((category) => category.id == _categoryId)) {
              _didFixCategoryMismatch = true;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  setState(() {
                    _categoryId = null;
                  });
                }
              });
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _TransactionFormHero(isEditing: _isEditing),
                      const SizedBox(height: 16),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(22.0),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: _QuickInfoTile(
                                        label: 'Tipo',
                                        value: _type == TransactionType.income ? 'Receita' : 'Despesa',
                                        color: _type == TransactionType.income ? const Color(0xFF2E7D32) : AppColors.primary,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _QuickInfoTile(
                                        label: 'Data',
                                        value: DateFormat('dd/MM/yyyy').format(_date),
                                        color: AppColors.wine,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                TextFormField(
                                  initialValue: _description,
                                  decoration: const InputDecoration(labelText: 'Descricao'),
                                  validator: (value) => (value == null || value.isEmpty) ? 'Descricao e obrigatoria' : null,
                                  onSaved: (value) => _description = value!,
                                ),
                                const SizedBox(height: 16),
                                TextFormField(
                                  initialValue: _amount.toString(),
                                  decoration: const InputDecoration(
                                    labelText: 'Valor',
                                    prefixText: 'R\$ ',
                                  ),
                                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                  validator: (value) {
                                    final amount = _parseAmount(value);
                                    if (amount == null || amount <= 0) {
                                      return 'Insira um valor valido.';
                                    }
                                    return null;
                                  },
                                  onSaved: (value) => _amount = _parseAmount(value)!,
                                ),
                                const SizedBox(height: 16),
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  title: const Text('Selecionar data'),
                                  subtitle: Text(DateFormat.yMd('pt_BR').format(_date)),
                                  trailing: const Icon(Icons.calendar_today),
                                  onTap: _selectDate,
                                ),
                                const SizedBox(height: 16),
                                SegmentedButton<TransactionType>(
                                  style: ButtonStyle(
                                    padding: WidgetStateProperty.all(
                                      const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
                                    ),
                                  ),
                                  segments: const [
                                    ButtonSegment(
                                      value: TransactionType.expense,
                                      label: Text('Despesa'),
                                      icon: Icon(Icons.arrow_downward_rounded),
                                    ),
                                    ButtonSegment(
                                      value: TransactionType.income,
                                      label: Text('Receita'),
                                      icon: Icon(Icons.arrow_upward_rounded),
                                    ),
                                  ],
                                  selected: {_type},
                                  onSelectionChanged: (newSelection) {
                                    setState(() {
                                      _type = newSelection.first;
                                      _categoryId = null;
                                    });
                                  },
                                ),
                                const SizedBox(height: 16),
                                DropdownButtonFormField<String>(
                                  value: _categoryId,
                                  decoration: InputDecoration(
                                    labelText: 'Categoria',
                                    helperText: filteredCategories.isEmpty
                                        ? 'Opcional. Cadastre categorias em Mais > Categorias.'
                                        : null,
                                  ),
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
                                ),
                                const SizedBox(height: 28),
                                ElevatedButton(
                                  onPressed: _submit,
                                  child: Text(_isEditing ? 'Salvar alteracoes' : 'Salvar transacao'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TransactionFormHero extends StatelessWidget {
  final bool isEditing;

  const _TransactionFormHero({required this.isEditing});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.premiumGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x331B0008),
            blurRadius: 26,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.16),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              isEditing ? Icons.edit_note_rounded : Icons.add_card_outlined,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isEditing ? 'Atualize a movimentacao' : 'Registre uma nova movimentacao',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Preencha os dados para manter seu painel financeiro organizado e preciso.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withOpacity(0.88),
                        height: 1.35,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickInfoTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _QuickInfoTile({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
