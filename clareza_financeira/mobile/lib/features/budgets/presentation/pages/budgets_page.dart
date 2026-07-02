import 'package:clareza_financeira/core/routes/app_routes.dart';
import 'package:clareza_financeira/core/utils/currency_formatter.dart';
import 'package:clareza_financeira/features/budgets/domain/entities/budget.dart';
import 'package:clareza_financeira/features/budgets/presentation/providers/budget_provider.dart';
import 'package:clareza_financeira/features/dashboard/presentation/widgets/error_display.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class BudgetsPage extends StatefulWidget {
  const BudgetsPage({super.key});

  @override
  State<BudgetsPage> createState() => _BudgetsPageState();
}

class _BudgetsPageState extends State<BudgetsPage> {
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchBudgets();
    });
  }

  void _fetchBudgets() {
    Provider.of<BudgetProvider>(context, listen: false)
        .fetchBudgets(month: _selectedDate.month, year: _selectedDate.year);
  }

  void _changeMonth(int increment) {
    setState(() {
      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + increment, 1);
    });
    _fetchBudgets();
  }

  void _showDeleteConfirmation(Budget budget) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar Exclusao'),
        content: Text('Tem certeza que deseja excluir o orcamento para "${budget.category?.name}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancelar')),
          TextButton(
            onPressed: () {
              Provider.of<BudgetProvider>(context, listen: false).deleteBudget(budget);
              Navigator.of(ctx).pop();
            },
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orcamentos Mensais')),
      body: Column(
        children: [
          _MonthSelector(
            selectedDate: _selectedDate,
            onPreviousMonth: () => _changeMonth(-1),
            onNextMonth: () => _changeMonth(1),
          ),
          Expanded(
            child: Consumer<BudgetProvider>(
              builder: (context, provider, child) {
                if (provider.state == BudgetState.loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (provider.state == BudgetState.error) {
                  return ErrorDisplay(
                    message: provider.errorMessage ?? 'Falha ao carregar orcamentos.',
                    onRetry: _fetchBudgets,
                  );
                }
                if (provider.budgets.isEmpty) {
                  return const Center(child: Text('Nenhum orcamento definido para este mes.'));
                }
                return ListView.builder(
                  itemCount: provider.budgets.length,
                  itemBuilder: (ctx, index) {
                    final budget = provider.budgets[index];
                    return _BudgetListItem(
                      budget: budget,
                      onEdit: () => Navigator.of(context).pushNamed(AppRoutes.budgetForm, arguments: budget),
                      onDelete: () => _showDeleteConfirmation(budget),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.budgetForm),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _MonthSelector extends StatelessWidget {
  final DateTime selectedDate;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;

  const _MonthSelector({
    required this.selectedDate,
    required this.onPreviousMonth,
    required this.onNextMonth,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(icon: const Icon(Icons.chevron_left), onPressed: onPreviousMonth),
          Text(
            DateFormat.yMMMM('pt_BR').format(selectedDate),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          IconButton(icon: const Icon(Icons.chevron_right), onPressed: onNextMonth),
        ],
      ),
    );
  }
}

class _BudgetListItem extends StatelessWidget {
  final Budget budget;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _BudgetListItem({
    required this.budget,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final category = budget.category;
    final progress = budget.percentageUsed;
    final progressColor = progress > 0.9 ? Colors.red : (progress > 0.7 ? Colors.orange : Colors.green);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 0,
      color: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: Colors.grey[200]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: category?.colorValue?.withOpacity(0.12) ?? Colors.grey.withOpacity(0.12),
                  radius: 24,
                  child: Icon(category?.iconData ?? Icons.category, color: category?.colorValue ?? Colors.grey, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    category?.name ?? 'Geral',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                PopupMenuButton(
                  onSelected: (value) {
                    if (value == 'edit') onEdit();
                    if (value == 'delete') onDelete();
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: 'edit', child: Text('Editar')),
                    const PopupMenuItem(value: 'delete', child: Text('Excluir')),
                  ],
                )
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Gasto: ${CurrencyFormatter.format(budget.spentAmount)}', style: const TextStyle(fontWeight: FontWeight.w600)),
                Text('Limite: ${CurrencyFormatter.format(budget.limitAmount)}', style: const TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[300],
              color: progressColor,
              minHeight: 10,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Restante: ${CurrencyFormatter.format(budget.remainingAmount)}',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
