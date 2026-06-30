import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:clareza_financeira/core/utils/currency_formatter.dart';
import 'package:clareza_financeira/features/transactions/domain/entities/transaction.dart';

class LatestTransactionsList extends StatelessWidget {
  final List<Transaction> transactions;

  const LatestTransactionsList({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Últimas Transações', style: Theme.of(context).textTheme.titleLarge),
                TextButton(
                  onPressed: () {
                    // TODO: Navigate to all transactions page
                  },
                  child: const Text('Ver todas'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (transactions.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24.0),
                child: Center(child: Text('Nenhuma transação recente.')),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: transactions.length,
                itemBuilder: (context, index) {
                  return _TransactionTile(transaction: transactions[index]);
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final Transaction transaction;

  const _TransactionTile({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.type == TransactionType.income;
    final color = isIncome ? Colors.green : Colors.red;
    final icon = isIncome ? Icons.arrow_upward : Icons.arrow_downward;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.1),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(transaction.description),
      subtitle: Text(transaction.category?.name ?? 'Sem Categoria'),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            CurrencyFormatter.format(transaction.amount),
            style: TextStyle(fontWeight: FontWeight.bold, color: color),
          ),
          Text(
            DateFormat('dd/MM/yy').format(transaction.date),
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

