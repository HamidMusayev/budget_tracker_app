import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Core
import 'core/theme/app_theme.dart';

// Data Layer
import 'data/datasources/i_local_data_source.dart';
import 'data/datasources/shared_preferences_data_source.dart';
import 'data/repositories/transaction_repository.dart';
import 'data/repositories/budget_repository.dart';

// Domain Layer
import 'domain/repositories/i_transaction_repository.dart';
import 'domain/repositories/i_budget_repository.dart';
import 'domain/usecases/transaction_usecases.dart';
import 'domain/usecases/budget_usecases.dart';

// Presentation Layer
import 'presentation/providers/budget_provider.dart';
import 'presentation/pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  
  runApp(BudgetTrackerApp(sharedPreferences: sharedPreferences));
}

class BudgetTrackerApp extends StatelessWidget {
  final SharedPreferences sharedPreferences;

  const BudgetTrackerApp({
    Key? key,
    required this.sharedPreferences,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Dependency Injection Setup
    final ILocalDataSource localDataSource = 
        SharedPreferencesDataSource(sharedPreferences);

    final ITransactionRepository transactionRepository = 
        TransactionRepository(localDataSource);
    
    final IBudgetRepository budgetRepository = 
        BudgetRepository(localDataSource);

    // Use Cases
    final getTransactionsUseCase = GetTransactionsUseCase(transactionRepository);
    final addTransactionUseCase = AddTransactionUseCase(transactionRepository);
    final deleteTransactionUseCase = DeleteTransactionUseCase(transactionRepository);
    final getBudgetsUseCase = GetBudgetsUseCase(budgetRepository);
    final addBudgetUseCase = AddBudgetUseCase(budgetRepository);

    return ChangeNotifierProvider(
      create: (_) => BudgetProvider(
        getTransactionsUseCase: getTransactionsUseCase,
        addTransactionUseCase: addTransactionUseCase,
        deleteTransactionUseCase: deleteTransactionUseCase,
        getBudgetsUseCase: getBudgetsUseCase,
        addBudgetUseCase: addBudgetUseCase,
      ),
      child: MaterialApp(
        title: 'Budget Tracker',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomePage(),
      ),
    );
  }
}
