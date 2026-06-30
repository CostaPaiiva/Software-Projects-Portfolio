import { Prisma, PrismaClient } from '@prisma/client';
import { z } from 'zod';
import { AppError } from '../../utils/app-error';

const prisma = new PrismaClient();

const CategorySchema = z.object({
  name: z.string().min(1, { message: 'Name is required' }),
  type: z.enum(['INCOME', 'EXPENSE'], { required_error: 'Type is required' }),
  icon: z.string().optional(),
  color: z.string().optional(),
});

const CategoryUpdateSchema = CategorySchema.partial();

export type CreateCategoryDTO = z.infer<typeof CategorySchema>;
export type UpdateCategoryDTO = z.infer<typeof CategoryUpdateSchema>;

async function create(data: CreateCategoryDTO, userId: string) {
  const { name, type, icon, color } = CategorySchema.parse(data);

  return prisma.category.create({
    data: {
      name,
      type,
      icon,
      color,
      userId,
    },
  });
}

async function findAllByUserId(userId: string) {
  return prisma.category.findMany({
    where: { userId },
    orderBy: {
      createdAt: 'asc',
    },
  });
}

async function findById(id: string, userId: string) {
  const category = await prisma.category.findUnique({
    where: { id },
  });

  if (!category) {
    throw new AppError('Category not found', 404);
  }

  if (category.userId !== userId) {
    throw new AppError('You are not authorized to access this category', 403);
  }

  return category;
}

async function update(id: string, data: UpdateCategoryDTO, userId: string) {
  // First, verify ownership
  await findById(id, userId);

  const { name, type, icon, color } = CategoryUpdateSchema.parse(data);

  return prisma.category.update({
    where: { id },
    data: { name, type, icon, color },
  });
}

async function remove(id: string, userId: string) {
  // First, verify ownership
  await findById(id, userId);
  
  // Check if the category is being used in transactions or budgets
  const relatedTransactions = await prisma.transaction.count({ where: { categoryId: id } });
  const relatedBudgets = await prisma.budget.count({ where: { categoryId: id } });

  if(relatedTransactions > 0 || relatedBudgets > 0) {
    throw new AppError('Cannot delete category because it is associated with existing transactions or budgets.', 409); // 409 Conflict
  }

  await prisma.category.delete({
    where: { id },
  });
}

export const categoryService = {
  create,
  findAllByUserId,
  findById,
  update,
  remove,
};
