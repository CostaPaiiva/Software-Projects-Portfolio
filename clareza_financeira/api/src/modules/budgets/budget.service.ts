import { Budget, Prisma, PrismaClient } from '@prisma/client';
import { z } from 'zod';
import { AppError } from '../../utils/app-error';
import { categoryService } from '../categories/category.service';
import { startOfMonth, endOfMonth } from 'date-fns';

const prisma = new PrismaClient();

// Schemas
const BudgetSchema = z.object({
  month: z.number().int().min(1).max(12),
  year: z.number().int().min(2000).max(2100),
  limitAmount: z.number().positive(),
  categoryId: z.string().uuid().optional(),
});

const BudgetUpdateSchema = BudgetSchema.partial();

const QuerySchema = z.object({
    month: z.coerce.number().int().min(1).max(12),
    year: z.coerce.number().int().min(2000).max(2100),
});

export type CreateBudgetDTO = z.infer<typeof BudgetSchema>;
export type UpdateBudgetDTO = z.infer<typeof BudgetUpdateSchema>;
export type BudgetQueryDTO = z.infer<typeof QuerySchema>;

export type BudgetWithDetails = Budget & {
    spentAmount: number;
    remainingAmount: number;
    usedPercentage: number;
    category?: { id: string; name: string; icon: string | null; color: string | null; };
};

// Helper to enrich a budget with spending details
async function addSpendingDetails(budget: Budget, userId: string): Promise<BudgetWithDetails> {
    const startDate = startOfMonth(new Date(budget.year, budget.month - 1));
    const endDate = endOfMonth(new Date(budget.year, budget.month - 1));

    const where: Prisma.TransactionWhereInput = {
        userId,
        type: 'EXPENSE',
        transactionDate: { gte: startDate, lte: endDate },
        categoryId: budget.categoryId // Filter by category if the budget has one
    };

    const result = await prisma.transaction.aggregate({
        where,
        _sum: { amount: true },
    });

    const spentAmount = result._sum.amount?.toNumber() ?? 0;
    const limitAmount = budget.limitAmount.toNumber();
    const remainingAmount = limitAmount - spentAmount;
    const usedPercentage = limitAmount > 0 ? (spentAmount / limitAmount) * 100 : 0;
    
    let categoryData;
    if(budget.categoryId) {
        const category = await prisma.category.findUnique({where: {id: budget.categoryId}, select: {id: true, name: true, icon: true, color: true}});
        categoryData = category;
    }

    return {
        ...budget,
        spentAmount,
        remainingAmount,
        usedPercentage: Math.min(usedPercentage, 100),
        category: categoryData,
    };
}


async function create(data: CreateBudgetDTO, userId: string): Promise<BudgetWithDetails> {
  const { month, year, limitAmount, categoryId } = BudgetSchema.parse(data);

  if (categoryId) {
    await categoryService.findById(categoryId, userId);
  }

  // Check if a budget for this month/year/category already exists
  const existingBudget = await prisma.budget.findFirst({
      where: { month, year, categoryId: categoryId ?? null, userId }
  });

  if (existingBudget) {
      throw new AppError('A budget for this category/month/year already exists.', 409);
  }

  const newBudget = await prisma.budget.create({
    data: { userId, month, year, limitAmount, categoryId },
  });

  return addSpendingDetails(newBudget, userId);
}

async function findAllByUserId(userId: string, query: BudgetQueryDTO): Promise<BudgetWithDetails[]> {
  const { month, year } = QuerySchema.parse(query);

  const budgets = await prisma.budget.findMany({
    where: { userId, month, year },
    orderBy: { createdAt: 'asc' },
  });

  // Enrich each budget with details
  return Promise.all(budgets.map(budget => addSpendingDetails(budget, userId)));
}

async function findById(id: string, userId: string): Promise<BudgetWithDetails> {
  const budget = await prisma.budget.findUnique({
    where: { id },
  });

  if (!budget) {
    throw new AppError('Budget not found', 404);
  }

  if (budget.userId !== userId) {
    throw new AppError('You are not authorized to access this budget', 403);
  }

  return addSpendingDetails(budget, userId);
}

async function update(id: string, data: UpdateBudgetDTO, userId: string): Promise<BudgetWithDetails> {
  await findById(id, userId); // Verifies ownership

  const { limitAmount, categoryId } = BudgetUpdateSchema.parse(data);

  if (categoryId) {
      await categoryService.findById(categoryId, userId);
  }
  
  const updatedBudget = await prisma.budget.update({
    where: { id },
    data: { limitAmount, categoryId },
  });

  return addSpendingDetails(updatedBudget, userId);
}

async function remove(id: string, userId: string) {
  await findById(id, userId); // Verifies ownership
  await prisma.budget.delete({ where: { id } });
}

export const budgetService = {
  create,
  findAllByUserId,
  findById,
  update,
  remove,
};
