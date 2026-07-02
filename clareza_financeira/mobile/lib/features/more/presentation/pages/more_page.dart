import 'package:clareza_financeira/core/routes/app_routes.dart';
import 'package:clareza_financeira/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mais Opcoes')),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFBFC), Color(0xFFFFF1F4), Color(0xFFFFFBFC)],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _MoreHero(),
            SizedBox(height: 20),
            _SectionHeader(title: 'Gestao'),
            SizedBox(height: 10),
            _MoreTile(
              icon: Icons.category_outlined,
              title: 'Categorias',
              subtitle: 'Organize receitas e despesas',
              route: AppRoutes.categories,
            ),
            _MoreTile(
              icon: Icons.pie_chart_outline,
              title: 'Orcamentos',
              subtitle: 'Acompanhe limites por categoria',
              route: AppRoutes.budgets,
            ),
            _MoreTile(
              icon: Icons.lightbulb_outline,
              title: 'Insights',
              subtitle: 'Leia destaques financeiros',
              route: AppRoutes.insights,
            ),
            SizedBox(height: 20),
            _SectionHeader(title: 'Servicos'),
            SizedBox(height: 10),
            _MoreTile(
              icon: Icons.payment_outlined,
              title: 'Pagamentos',
              subtitle: 'Visualize operacoes demo',
              route: AppRoutes.payments,
            ),
            _MoreTile(
              icon: Icons.receipt_long_outlined,
              title: 'Comprovantes',
              subtitle: 'Consulte registros demonstrativos',
              route: AppRoutes.receipts,
            ),
            _MoreTile(
              icon: Icons.account_balance_outlined,
              title: 'Integracao Bancaria',
              subtitle: 'Explore a experiencia conectada',
              route: AppRoutes.bankIntegration,
            ),
            _MoreTile(
              icon: Icons.notifications_none_rounded,
              title: 'Notificacoes',
              subtitle: 'Acompanhe alertas e avisos',
              route: AppRoutes.notifications,
            ),
          ],
        ),
      ),
    );
  }
}

class _MoreHero extends StatelessWidget {
  const _MoreHero();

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
            child: const Icon(Icons.dashboard_customize_outlined, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Central de recursos',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Acesse configuracoes, gestao financeira e experiencias complementares do app.',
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

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.black,
            letterSpacing: -0.2,
          ),
    );
  }
}

class _MoreTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String route;

  const _MoreTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Theme.of(context).colorScheme.primary.withOpacity(0.10),
          ),
          child: Icon(icon, color: Theme.of(context).colorScheme.primary, size: 24),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.darkGrey,
                  height: 1.3,
                ),
          ),
        ),
        trailing: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).colorScheme.primary.withOpacity(0.08),
          ),
          child: Icon(
            Icons.chevron_right_rounded,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        onTap: () => Navigator.of(context).pushNamed(route),
      ),
    );
  }
}
