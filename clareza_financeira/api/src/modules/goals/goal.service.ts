import { FinancialGoal, PrismaClient } from '@prisma/client';
import { z } from 'zod';
import { AppError } from '../../utils/app-error';

const prisma = new PrismaClient();

// Schemas
const GoalSchema = z.object({
  title: z.string().min(1, { message: 'Title is required' }),
  targetAmount: z.number().positive({ message: 'Target amount must be greater than zero' }),
  currentAmount: z.number().nonnegative({ message: 'Current amount cannot be negative' }).optional().default(0),
  deadline: z.string().datetime({ message: 'Invalid date format' }).optional(),
});

const GoalUpdateSchema = GoalSchema.partial();

export type CreateGoalDTO = z.infer<typeof GoalSchema>;
export type UpdateGoalDTO = z.infer<typeof GoalUpdateSchema>;

type GoalWithProgress = FinancialGoal & { progressPercentage: number };

function addProgressPercentage(goal: FinancialGoal): GoalWithProgress {
    const { currentAmount, targetAmount } = goal;
    const percentage = (currentAmount.toNumber() / targetAmount.toNumber()) * 100;
    return {
        ...goal,
        progressPercentage: Math.min(percentage, 100) // Cap at 100%
    };
}


async function create(data: CreateGoalDTO, userId: string): Promise<GoalWithProgress> {
  const { title, targetAmount, currentAmount, deadline } = GoalSchema.parse(data);

  const newGoal = await prisma.financialGoal.create({
    data: {
      userId,
      title,
      targetAmount,
      currentAmount,
      deadline: deadline ? new Date(deadline) : undefined,
    },
  });

  return addProgressPercentage(newGoal);
}

async function findAllByUserId(userId: string): Promise<GoalWithProgress[]> {
  const goals = await prisma.financialGoal.findMany({
    where: { userId },
    orderBy: {
      deadline: 'asc',
    },
  });
  return goals.map(addProgressPercentage);
}

async function findById(id: string, userId: string): Promise<GoalWithProgress> {
  const goal = await prisma.financialGoal.findUnique({
    where: { id },
  });

  if (!goal) {
    throw new AppError('Financial goal not found', 404);
  }

  if (goal.userId !== userId) {
    throw new AppError('You are not authorized to access this financial goal', 403);
  }

  return addProgressPercentage(goal);
}

async function update(id: string, data: UpdateGoalDTO, userId: string): Promise<GoalWithProgress> {
  // First, verify ownership
  const existingGoal = await findById(id, userId);

  const { title, targetAmount, currentAmount, deadline } = GoalUpdateSchema.parse(data);
  
  if(targetAmount !== undefined && targetAmount <= 0) {
      throw new AppError('Target amount must be greater than zero', 400);
  }

  const updatedGoal = await prisma.financialGoal.update({
    where: { id },
    data: { 
        title, 
        targetAmount, 
        currentAmount, 
        deadline: deadline ? new Date(deadline) : undefined 
    },
  });

  return addProgressPercentage(updatedGoal);
}

async function remove(id: string, userId: string) {
  // First, verify ownership
  await findById(id, userId);

  await prisma.financialGoal.delete({
    where: { id },
  });
}

export const goalService = {
  create,
  findAllByUserId,
  findById,
  update,
  remove,
};
