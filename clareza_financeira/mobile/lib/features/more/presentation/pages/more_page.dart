import 'package:flutter/material.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mais Opções')),
      body: ListView(
        children: const [
          ListTile(title: Text('Categorias')),
          ListTile(title: Text('Orçamentos')),
          ListTile(title: Text('Insights')),
          Divider(),
          ListTile(title: Text('Pagamentos')),
          ListTile(title: Text('Comprovantes')),
          ListTile(title: Text('Integração Bancária')),
          ListTile(title: Text('Notificações')),
        ],
      ),
    );
  }
}
