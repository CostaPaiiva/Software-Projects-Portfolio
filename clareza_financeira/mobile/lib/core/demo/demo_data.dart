import 'package:clareza_financeira/features/budgets/domain/entities/budget.dart';
import 'package:clareza_financeira/features/categories/domain/entities/category.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/category_expense.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/monthly_evolution.dart';
import 'package:clareza_financeira/features/goals/domain/entities/goal.dart';
import 'package:clareza_financeira/features/insights/domain/entities/insight.dart';
import 'package:clareza_financeira/features/transactions/domain/entities/transaction.dart';

class DemoData {
  static final Category alimentacao = Category(
    id: 'demo-alimentacao',
    name: 'Alimentacao',
    type: CategoryType.expense,
    icon: 'food',
    color: '#E53935',
  );

  static final Category transporte = Category(
    id: 'demo-transporte',
    name: 'Transporte',
    type: CategoryType.expense,
    icon: 'transport',
    color: '#FF9800',
  );

  static final Category salario = Category(
    id: 'demo-salario',
    name: 'Salario',
    type: CategoryType.income,
    icon: 'salary',
    color: '#28A745',
  );

  static List<Category> get categories => [alimentacao, transporte, salario];

  static List<Transaction> get transactions {
    final now = DateTime.now();
    return [
      Transaction(
        id: 'demo-tx-1',
        description: 'Salario mensal',
        amount: 4200,
        date: DateTime(now.year, now.month, 5),
        type: TransactionType.income,
        categoryId: salario.id,
        category: salario,
      ),
      Transaction(
        id: 'demo-tx-2',
        description: 'Supermercado',
        amount: 386.75,
        date: DateTime(now.year, now.month, 9),
        type: TransactionType.expense,
        categoryId: alimentacao.id,
        category: alimentacao,
      ),
      Transaction(
        id: 'demo-tx-3',
        description: 'Combustivel',
        amount: 180,
        date: DateTime(now.year, now.month, 11),
        type: TransactionType.expense,
        categoryId: transporte.id,
        category: transporte,
      ),
    ];
  }

  static List<Goal> get goals => [
        Goal(
          id: 'demo-goal-1',
          name: 'Reserva de emergencia',
          targetAmount: 12000,
          currentAmount: 4650,
          targetDate: DateTime(DateTime.now().year, 12, 31),
        ),
        Goal(
          id: 'demo-goal-2',
          name: 'Viagem de ferias',
          targetAmount: 6000,
          currentAmount: 2100,
          targetDate: DateTime(DateTime.now().year + 1, 3, 15),
        ),
      ];

  static List<Budget> get budgets => [
        Budget(
          id: 'demo-budget-1',
          limitAmount: 1200,
          spentAmount: 386.75,
          month: DateTime.now().month,
          year: DateTime.now().year,
          categoryId: alimentacao.id,
          category: alimentacao,
        ),
        Budget(
          id: 'demo-budget-2',
          limitAmount: 650,
          spentAmount: 180,
          month: DateTime.now().month,
          year: DateTime.now().year,
          categoryId: transporte.id,
          category: transporte,
        ),
      ];

  static List<Insight> get insights => [
        Insight(
          title: 'Despesas controladas',
          message: 'Voce usou 32% do limite de alimentacao neste mes.',
        ),
        Insight(
          title: 'Meta em progresso',
          message: 'Sua reserva de emergencia ja passou de um terco do objetivo.',
        ),
        Insight(
          title: 'Entrada principal',
          message: 'O salario mensal representa a maior parte das receitas cadastradas.',
        ),
      ];

  static DashboardSummary get dashboardSummary => DashboardSummary(
        monthBalance: 3633.25,
        monthIncome: 4200,
        monthExpenses: 566.75,
        latestTransactions: transactions,
        expensesByCategory: [
          CategoryExpense(categoryName: 'Alimentacao', totalAmount: 386.75),
          CategoryExpense(categoryName: 'Transporte', totalAmount: 180),
        ],
        monthlyEvolution: [
          MonthlyEvolution(month: 'Mar', totalAmount: 2450),
          MonthlyEvolution(month: 'Abr', totalAmount: 2880),
          MonthlyEvolution(month: 'Mai', totalAmount: 3210),
          MonthlyEvolution(month: 'Jun', totalAmount: 3633.25),
        ],
      );

  static List<DemoFeatureItem> get payments => [
        DemoFeatureItem('Aluguel', 'Vence em 5 dias', 'R\$ 1.450,00'),
        DemoFeatureItem('Internet', 'Agendado para amanha', 'R\$ 119,90'),
        DemoFeatureItem('Cartao de credito', 'Fatura aberta', 'R\$ 842,30'),
      ];

  static List<DemoFeatureItem> get receipts => [
        DemoFeatureItem('Supermercado', 'Comprovante validado', '09 jul'),
        DemoFeatureItem('Combustivel', 'Anexo pendente', '11 jul'),
        DemoFeatureItem('Farmacia', 'PDF importado', '13 jul'),
      ];

  static List<DemoFeatureItem> get bankIntegrations => [
        DemoFeatureItem('Banco Principal', 'Sincronizado ha 12 min', 'Ativo'),
        DemoFeatureItem('Cartao Black', 'Aguardando MFA', 'Pendente'),
        DemoFeatureItem('Conta investimentos', 'Leitura mensal', 'Ativo'),
      ];

  static List<DemoFeatureItem> get notifications => [
        DemoFeatureItem('Orcamento perto do limite', 'Alimentacao chegou a 32%', 'Hoje'),
        DemoFeatureItem('Meta atualizada', 'Reserva recebeu novo aporte', 'Ontem'),
        DemoFeatureItem('Pagamento agendado', 'Internet vence amanha', 'Amanha'),
      ];
}

class DemoFeatureItem {
  final String title;
  final String subtitle;
  final String trailing;

  const DemoFeatureItem(this.title, this.subtitle, this.trailing);
}
