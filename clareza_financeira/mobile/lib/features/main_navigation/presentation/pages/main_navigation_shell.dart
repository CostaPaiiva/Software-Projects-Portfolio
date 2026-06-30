import 'package:flutter/material.dart';
import 'package:clareza_financeira/core/routes/app_routes.dart';
import 'package:clareza_financeira/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:clareza_financeira/features/transactions/presentation/pages/transactions_page.dart';
import 'package:clareza_financeira/features/goals/presentation/pages/goals_page.dart';
import 'package:clareza_financeira/features/more/presentation/pages/more_page.dart';

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    DashboardPage(),
    TransactionsPage(),
    GoalsPage(),
    MorePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Show FAB only on Dashboard and Transactions pages
    final showFab = _selectedIndex == 0 || _selectedIndex == 1;

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz_rounded),
            label: 'Transações',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.flag_rounded),
            label: 'Metas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz_rounded),
            label: 'Mais',
          ),
        ],
      ),
      floatingActionButton: showFab ? FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(AppRoutes.transactionForm);
        },
        child: const Icon(Icons.add),
      ) : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
