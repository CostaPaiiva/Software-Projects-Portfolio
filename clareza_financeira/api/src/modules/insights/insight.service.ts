import { dashboardService, DashboardQueryDTO } from '../dashboard/dashboard.service';
import { budgetService } from '../budgets/budget.service';
import { subMonths, getMonth, getYear } from 'date-fns';

type Insight = {
  type: 'warning' | 'success' | 'info';
  title: string;
  message: string;
};

async function generateInsights(userId: string, query: DashboardQueryDTO): Promise<Insight[]> {
  const insights: Insight[] = [];
  const { month, year } = query;
  const targetDate = (month && year) ? new Date(year, month - 1) : new Date();

  // --- Get data from existing services ---
  const summary = await dashboardService.getSummary(userId, { month, year });
  
  const prevMonthDate = subMonths(targetDate, 1);
  const prevMonthQuery = { month: getMonth(prevMonthDate) + 1, year: getYear(prevMonthDate) };
  const prevMonthSummary = await dashboardService.getSummary(userId, prevMonthQuery);
  
  const budgets = await budgetService.findAllByUserId(userId, { month: getMonth(targetDate) + 1, year: getYear(targetDate) });

  // --- Generate Insights based on rules ---

  // 1. Top Spending Category
  if (summary.expensesByCategory.length > 0) {
    const topCategory = summary.expensesByCategory[0];
    insights.push({
      type: 'info',
      title: 'Principal Gasto do Mês',
      message: `Sua maior categoria de despesa este mês foi "${topCategory.category.name}", com um total de R$ ${topCategory.total.toFixed(2)}.`,
    });
  }

  // 2. Expense Comparison with Previous Month
  if (summary.totalExpense > 0 && prevMonthSummary.totalExpense > 0) {
    const difference = summary.totalExpense - prevMonthSummary.totalExpense;
    const percentageChange = (difference / prevMonthSummary.totalExpense) * 100;
    if (percentageChange > 10) {
      insights.push({
        type: 'warning',
        title: 'Aumento nas Despesas',
        message: `Atenção! Suas despesas aumentaram ${percentageChange.toFixed(0)}% em comparação com o mês anterior.`,
      });
    } else if (percentageChange < -10) {
        insights.push({
            type: 'success',
            title: 'Redução de Despesas',
            message: `Parabéns! Você reduziu suas despesas em ${Math.abs(percentageChange).toFixed(0)}% este mês.`,
        });
    }
  }

  // 3. High Expense Ratio Alert
  if (summary.totalIncome > 0 && (summary.totalExpense / summary.totalIncome) > 0.8) {
    const ratio = (summary.totalExpense / summary.totalIncome) * 100;
    insights.push({
      type: 'warning',
      title: 'Despesas Elevadas',
      message: `Cuidado! Suas despesas representam ${ratio.toFixed(0)}% do total de suas receitas este mês.`,
    });
  }

  // 4. Budget Overrun Alert
  for (const budget of budgets) {
    if (budget.usedPercentage >= 100) {
      insights.push({
        type: 'warning',
        title: 'Orçamento Excedido',
        message: `Você ultrapassou o orçamento para a categoria "${budget.category?.name ?? 'Geral'}". Gasto: R$ ${budget.spentAmount.toFixed(2)} de R$ ${budget.limitAmount.toFixed(2)}.`,
      });
    } else if (budget.usedPercentage > 80) {
        insights.push({
            type: 'info',
            title: 'Orçamento Quase no Limite',
            message: `Atenção, você já utilizou mais de 80% do seu orçamento para "${budget.category?.name ?? 'Geral'}".`,
        });
    }
  }

  // 5. Best Balance Evolution
  if (summary.monthlyEvolution.length > 1) {
    let bestMonth = null;
    let maxImprovement = 0;

    for (let i = 1; i < summary.monthlyEvolution.length; i++) {
        const current = summary.monthlyEvolution[i];
        const previous = summary.monthlyEvolution[i - 1];
        const improvement = current.balance - previous.balance;

        if (improvement > maxImprovement) {
            maxImprovement = improvement;
            bestMonth = current;
        }
    }
    if (bestMonth && maxImprovement > 0) {
        insights.push({
            type: 'success',
            title: 'Excelente Evolução',
            message: `Parabéns! Seu melhor mês nos últimos 6 meses foi ${bestMonth.month}, com uma melhoria de saldo de R$ ${maxImprovement.toFixed(2)} em relação ao mês anterior.`,
        });
    }
  }

  return insights;
}

export const insightService = {
  generateInsights,
};
