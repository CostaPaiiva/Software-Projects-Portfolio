import 'package:clareza_financeira/core/utils/currency_formatter.dart';
import 'package:clareza_financeira/core/widgets/section_title.dart';
import 'package:clareza_financeira/features/transactions/domain/entities/transaction.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LatestTransactionsList extends StatefulWidget {
  final List<Transaction> transactions;

  const LatestTransactionsList({super.key, required this.transactions});

  @override
  State<LatestTransactionsList> createState() => _LatestTransactionsListState();
}

class _LatestTransactionsListState extends State<LatestTransactionsList> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title: 'Ultimas Transacoes',
        ),
        const SizedBox(height: 8),
        if (widget.transactions.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32.0),
            child: Center(child: Text('Nenhuma transacao recente.')),
          )
        else
          SizedBox(
            height: 320,
            child: Scrollbar(
              controller: _scrollController,
              thumbVisibility: widget.transactions.length > 3,
              child: ListView.builder(
                controller: _scrollController,
                itemCount: widget.transactions.length > 5 ? 5 : widget.transactions.length,
                itemBuilder: (context, index) {
                  return _TransactionListItem(transaction: widget.transactions[index]);
                },
              ),
            ),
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
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Colors.grey[200]!),
      ),
      color: Theme.of(context).colorScheme.surface,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: category?.colorValue.withOpacity(0.12) ?? Colors.grey.withOpacity(0.12),
          radius: 24,
          child: Icon(category?.iconData ?? Icons.category, color: category?.colorValue ?? Colors.grey),
        ),
        title: Text(
          transaction.description,
          style: const TextStyle(fontWeight: FontWeight.w700),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(
            category?.name ?? 'Sem categoria',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${isIncome ? '' : '- '}${CurrencyFormatter.format(transaction.amount)}',
              style: TextStyle(fontWeight: FontWeight.w800, color: amountColor, fontSize: 16),
            ),
            const SizedBox(height: 2),
            Text(
              DateFormat('dd/MM/yy').format(transaction.date),
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
        onTap: () {},
      ),
    );
  }
}
