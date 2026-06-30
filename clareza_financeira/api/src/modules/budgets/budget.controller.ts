import { Request, Response } from 'express';
import { successResponse } from '../../utils/api-response';
import { budgetService, CreateBudgetDTO, UpdateBudgetDTO, BudgetQueryDTO } from './budget.service';
import { AppError } from '../../utils/app-error';

async function create(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const budget = await budgetService.create(req.body as CreateBudgetDTO, userId);
  return successResponse(res, budget, 201);
}

async function findAll(req: Request, res: Response) {
  const { month, year } = req.query;
  if (!month || !year) {
      throw new AppError('Month and year query parameters are required.', 400);
  }
  const userId = (req as any).user.id;
  const budgets = await budgetService.findAllByUserId(userId, req.query as BudgetQueryDTO);
  return successResponse(res, budgets);
}

async function findOne(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const id = req.params.id;
  const budget = await budgetService.findById(id, userId);
  return successResponse(res, budget);
}

async function update(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const id = req.params.id;
  const updatedBudget = await budgetService.update(id, req.body as UpdateBudgetDTO, userId);
  return successResponse(res, updatedBudget);
}

async function remove(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const id = req.params.id;
  await budgetService.remove(id, userId);
  return successResponse(res, { id });
}

export const budgetController = {
  create,
  findAll,
  findOne,
  update,
  remove,
};
