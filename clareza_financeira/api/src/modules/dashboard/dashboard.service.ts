import { Prisma, PrismaClient, TransactionType } from '@prisma/client';
import { z } from 'zod';
import { subMonths, startOfMonth, endOfMonth } from 'date-fns';

const prisma = new PrismaClient();

const QuerySchema = z.object({
    month: z.coerce.number().int().min(1).max(12).optional(),
    year: z.coerce.number().int().min(2000).max(2100).optional(),
});

export type DashboardQueryDTO = z.infer<typeof QuerySchema>;

async function getSummary(userId: string, query: DashboardQueryDTO) {
    const { month, year } = QuerySchema.parse(query);
    const targetDate = (month && year) ? new Date(year, month - 1) : new Date();

    const startDate = startOfMonth(targetDate);
    const endDate = endOfMonth(targetDate);

    // 1. Totals and Balance
    const totals = await prisma.transaction.groupBy({
        by: ['type'],
        where: {
            userId,
            transactionDate: { gte: startDate, lte: endDate },
        },
        _sum: { amount: true },
    });

    const totalIncome = totals.find(t => t.type === 'INCOME')?._sum.amount?.toNumber() ?? 0;
    const totalExpense = totals.find(t => t.type === 'EXPENSE')?._sum.amount?.toNumber() ?? 0;
    const balance = totalIncome - totalExpense;

    // 2. Expenses by Category
    const expensesByCategoryData = await prisma.transaction.groupBy({
        by: ['categoryId'],
        where: {
            userId,
            type: 'EXPENSE',
            transactionDate: { gte: startDate, lte: endDate },
            categoryId: { not: null },
        },
        _sum: { amount: true },
        orderBy: { _sum: { amount: 'desc' } },
    });

    const categoryIds = expensesByCategoryData.map(item => item.categoryId as string);
    const categories = await prisma.category.findMany({ where: { id: { in: categoryIds } } });
    const categoryMap = new Map(categories.map(c => [c.id, c]));
    
    const expensesByCategory = expensesByCategoryData.map(item => {
        const category = categoryMap.get(item.categoryId!);
        const total = item._sum.amount?.toNumber() ?? 0;
        return {
            category: {
                id: category?.id,
                name: category?.name,
                icon: category?.icon,
                color: category?.color,
            },
            total,
            percentage: totalExpense > 0 ? (total / totalExpense) * 100 : 0,
        };
    });

    // 3. Income by Category
     const incomeByCategoryData = await prisma.transaction.groupBy({
        by: ['categoryId'],
        where: {
            userId,
            type: 'INCOME',
            transactionDate: { gte: startDate, lte: endDate },
            categoryId: { not: null },
        },
        _sum: { amount: true },
        orderBy: { _sum: { amount: 'desc' } },
    });
    
    const incomeCategoryIds = incomeByCategoryData.map(item => item.categoryId as string);
    const incomeCategories = await prisma.category.findMany({ where: { id: { in: incomeCategoryIds } } });
    const incomeCategoryMap = new Map(incomeCategories.map(c => [c.id, c]));

    const incomeByCategory = incomeByCategoryData.map(item => {
        const category = incomeCategoryMap.get(item.categoryId!);
        const total = item._sum.amount?.toNumber() ?? 0;
        return {
            category: {
                id: category?.id,
                name: category?.name,
                icon: category?.icon,
                color: category?.color,
            },
            total,
            percentage: totalIncome > 0 ? (total / totalIncome) * 100 : 0,
        };
    });


    // 4. Monthly Evolution (last 6 months)
    const monthlyEvolution = [];
    for (let i = 5; i >= 0; i--) {
        const date = subMonths(targetDate, i);
        const monthStart = startOfMonth(date);
        const monthEnd = endOfMonth(date);

        const monthlyTotals = await prisma.transaction.groupBy({
            by: ['type'],
            where: {
                userId,
                transactionDate: { gte: monthStart, lte: monthEnd },
            },
            _sum: { amount: true },
        });

        const income = monthlyTotals.find(t => t.type === 'INCOME')?._sum.amount?.toNumber() ?? 0;
        const expense = monthlyTotals.find(t => t.type === 'EXPENSE')?._sum.amount?.toNumber() ?? 0;
        
        monthlyEvolution.push({
            month: date.toLocaleString('default', { month: 'short' }),
            year: date.getFullYear(),
            income,
            expense,
            balance: income - expense,
        });
    }

    // 5. Recent Transactions
    const recentTransactions = await prisma.transaction.findMany({
        where: { userId },
        orderBy: { transactionDate: 'desc' },
        take: 5,
        include: {
            category: { select: { name: true, icon: true, color: true } },
        }
    });

    return {
        totalIncome,
        totalExpense,
        balance,
        expensesByCategory,
        incomeByCategory,
        monthlyEvolution,
        recentTransactions,
    };
}


export const dashboardService = {
  getSummary,
};
