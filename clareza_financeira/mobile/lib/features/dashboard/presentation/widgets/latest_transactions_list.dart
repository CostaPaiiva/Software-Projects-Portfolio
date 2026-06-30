import 'package:clareza_financeira/core/widgets/section_title.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:clareza_financeira/core/utils/currency_formatter.dart';
import 'package:clareza_financeira/features/transactions/domain/entities/transaction.dart';
import 'package:clareza_financeira/core/routes/app_routes.dart';

class LatestTransactionsList extends StatelessWidget {
  final List<Transaction> transactions;

  const LatestTransactionsList({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         SectionTitle(
          title: 'Últimas Transações',
          onSeeAll: () {
            // TODO: This should navigate to the transactions tab
          },
        ),
        const SizedBox(height: 8),
        if (transactions.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32.0),
            child: Center(child: Text('Nenhuma transação recente.')),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: transactions.length > 5 ? 5 : transactions.length, // Show max 5
            itemBuilder: (context, index) {
              return _TransactionListItem(transaction: transactions[index]);
            },
          ),
      ],
    );
  }
}

class _TransactionListItem extends StatelessWidget {
  final Transaction transaction;

  const _TransactionListItem({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.type == TransactionType.income;
    final amountColor = isIncome ? Colors.green.shade600 : Colors.red.shade600;
    final category = transaction.category;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey[200]!),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: category?.colorValue.withOpacity(0.1) ?? Colors.grey.withOpacity(0.1),
          child: Icon(category?.iconData ?? Icons.category, color: category?.colorValue ?? Colors.grey),
        ),
        title: Text(transaction.description, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(category?.name ?? 'Sem categoria'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${isIncome ? '' : '- '}${CurrencyFormatter.format(transaction.amount)}',
              style: TextStyle(fontWeight: FontWeight.bold, color: amountColor, fontSize: 16),
            ),
            const SizedBox(height: 2),
            Text(
              DateFormat('dd/MM/yy').format(transaction.date),
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
        onTap: () {
          // Navigate to edit page
          Navigator.of(context).pushNamed(AppRoutes.transactionForm, arguments: transaction);
        },
      ),
    );
  }
}

