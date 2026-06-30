import 'package:flutter/material.dart';
import 'package:clareza_financeira/core/routes/app_routes.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mais Opções')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.category),
            title: const Text('Categorias'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.of(context).pushNamed(AppRoutes.categories);
            },
          ),
          ListTile(
            leading: const Icon(Icons.pie_chart),
            title: const Text('Orçamentos'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.of(context).pushNamed(AppRoutes.budgets);
            },
          ),
          ListTile(
            leading: const Icon(Icons.lightbulb), 
            title: const Text('Insights'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.comingSoon),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.payment), 
            title: const Text('Pagamentos'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.comingSoon),
          ),
          ListTile(
            leading: const Icon(Icons.receipt), 
            title: const Text('Comprovantes'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.comingSoon),
          ),
          ListTile(
            leading: const Icon(Icons.account_balance), 
            title: const Text('Integração Bancária'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.comingSoon),
          ),
          ListTile(
            leading: const Icon(Icons.notifications), 
            title: const Text('Notificações'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.comingSoon),
          ),
        ],
      ),
    );
  }
}
