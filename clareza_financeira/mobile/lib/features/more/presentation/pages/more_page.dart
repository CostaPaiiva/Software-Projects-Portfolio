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
          const ListTile(leading: Icon(Icons.pie_chart), title: Text('Orçamentos')),
          const ListTile(leading: Icon(Icons.lightbulb), title: Text('Insights')),
          const Divider(),
          const ListTile(leading: Icon(Icons.payment), title: Text('Pagamentos')),
          const ListTile(leading: Icon(Icons.receipt), title: Text('Comprovantes')),
          const ListTile(leading: Icon(Icons.account_balance), title: Text('Integração Bancária')),
          const ListTile(leading: Icon(Icons.notifications), title: Text('Notificações')),
        ],
      ),
    );
  }
}
