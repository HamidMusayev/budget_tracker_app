import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/budget_provider.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import 'dashboard_page.dart';
import 'transactions_page.dart';
import 'budgets_page.dart';
import 'stats_page.dart';
import 'add_transaction_page.dart';

// Main Coordinator Page - Single Responsibility
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // Load data when page initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BudgetProvider>().loadData();
    });
  }

  void _onItemSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  void _showAddTransactionDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddTransactionPage(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BudgetProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final List<Widget> pages = [
          const DashboardPage(),
          const TransactionsPage(),
          const BudgetsPage(),
          const StatsPage(),
        ];

        return Scaffold(
          body: pages[_selectedIndex],
          floatingActionButton: _selectedIndex == 1
              ? FloatingActionButton(
                  onPressed: _showAddTransactionDialog,
                  backgroundColor: const Color(0xFF4F46E5),
                  child: const Icon(Icons.add),
                )
              : null,
          bottomNavigationBar: CustomBottomNavBar(
            selectedIndex: _selectedIndex,
            onItemSelected: _onItemSelected,
          ),
        );
      },
    );
  }
}
