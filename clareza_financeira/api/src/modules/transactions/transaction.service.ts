import { Prisma, PrismaClient, TransactionType } from '@prisma/client';
import { z } from 'zod';
import { AppError } from '../../utils/app-error';
import { categoryService } from '../categories/category.service';

const prisma = new PrismaClient();

// Schemas
const TransactionSchema = z.object({
  title: z.string().min(1, { message: 'Title is required' }),
  amount: z.number().positive({ message: 'Amount must be a positive number' }),
  type: z.nativeEnum(TransactionType),
  transactionDate: z.string().datetime({ message: 'Invalid date format' }),
  categoryId: z.string().uuid({ message: 'Invalid category ID' }).optional(),
  description: z.string().optional(),
});

const TransactionUpdateSchema = TransactionSchema.partial();

const QuerySchema = z.object({
    month: z.coerce.number().int().min(1).max(12).optional(),
    year: z.coerce.number().int().min(2000).max(2100).optional(),
    type: z.nativeEnum(TransactionType).optional(),
    categoryId: z.string().uuid().optional(),
});


export type CreateTransactionDTO = z.infer<typeof TransactionSchema>;
export type UpdateTransactionDTO = z.infer<typeof TransactionUpdateSchema>;
export type TransactionQueryDTO = z.infer<typeof QuerySchema>;


async function create(data: CreateTransactionDTO, userId: string) {
  const { title, amount, type, transactionDate, categoryId, description } = TransactionSchema.parse(data);

  // If a category is provided, validate its ownership
  if (categoryId) {
    await categoryService.findById(categoryId, userId);
  }

  return prisma.transaction.create({
    data: {
      userId,
      title,
      amount,
      type,
      transactionDate: new Date(transactionDate),
      categoryId,
      description,
    },
  });
}

async function findAllByUserId(userId: string, query: TransactionQueryDTO) {
  const { month, year, type, categoryId } = QuerySchema.parse(query);
  const where: Prisma.TransactionWhereInput = { userId };

  if (type) {
    where.type = type;
  }
  if (categoryId) {
    where.categoryId = categoryId;
  }
  if (month && year) {
    const startDate = new Date(year, month - 1, 1);
    const endDate = new Date(year, month, 0); // Last day of the month
    where.transactionDate = {
      gte: startDate,
      lte: endDate,
    };
  } else if(year) {
    const startDate = new Date(year, 0, 1);
    const endDate = new Date(year, 11, 31);
    where.transactionDate = {
      gte: startDate,
      lte: endDate,
    };
  }


  return prisma.transaction.findMany({
    where,
    include: {
      category: {
        select: { name: true, icon: true, color: true },
      },
    },
    orderBy: {
      transactionDate: 'desc',
    },
  });
}

async function findById(id: string, userId: string) {
  const transaction = await prisma.transaction.findUnique({
    where: { id },
    include: {
        category: {
            select: { name: true, icon: true, color: true },
        }
    }
  });

  if (!transaction) {
    throw new AppError('Transaction not found', 404);
  }

  if (transaction.userId !== userId) {
    throw new AppError('You are not authorized to access this transaction', 403);
  }

  return transaction;
}

async function update(id: string, data: UpdateTransactionDTO, userId: string) {
  // First, verify ownership of the transaction
  await findById(id, userId);

  const { title, amount, type, transactionDate, categoryId, description } = TransactionUpdateSchema.parse(data);

  // If a new category is provided, validate its ownership
  if (categoryId) {
    await categoryService.findById(categoryId, userId);
  }

  return prisma.transaction.update({
    where: { id },
    data: {
      title,
      amount,
      type,
      transactionDate: transactionDate ? new Date(transactionDate) : undefined,
      categoryId,
      description,
    },
  });
}

async function remove(id: string, userId: string) {
  // First, verify ownership
  await findById(id, userId);

  await prisma.transaction.delete({
    where: { id },
  });
}

export const transactionService = {
  create,
  findAllByUserId,
  findById,
  update,
  remove,
};
