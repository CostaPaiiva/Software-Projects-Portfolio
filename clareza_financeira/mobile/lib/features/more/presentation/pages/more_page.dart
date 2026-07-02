import 'package:clareza_financeira/core/routes/app_routes.dart';
import 'package:flutter/material.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mais Opcoes')),
      body: ListView(
        children: [
          _MoreTile(
            icon: Icons.category,
            title: 'Categorias',
            route: AppRoutes.categories,
          ),
          _MoreTile(
            icon: Icons.pie_chart,
            title: 'Orcamentos',
            route: AppRoutes.budgets,
          ),
          _MoreTile(
            icon: Icons.lightbulb,
            title: 'Insights',
            route: AppRoutes.insights,
          ),
          const Divider(),
          _MoreTile(
            icon: Icons.payment,
            title: 'Pagamentos',
            route: AppRoutes.payments,
          ),
          _MoreTile(
            icon: Icons.receipt_long,
            title: 'Comprovantes',
            route: AppRoutes.receipts,
          ),
          _MoreTile(
            icon: Icons.account_balance,
            title: 'Integracao Bancaria',
            route: AppRoutes.bankIntegration,
          ),
          _MoreTile(
            icon: Icons.notifications,
            title: 'Notificacoes',
            route: AppRoutes.notifications,
          ),
        ],
      ),
    );
  }
}

class _MoreTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String route;

  const _MoreTile({
    required this.icon,
    required this.title,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context).pushNamed(route),
    );
  }
}
