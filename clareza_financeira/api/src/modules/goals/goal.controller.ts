import { Request, Response } from 'express';
import { successResponse } from '../../utils/api-response';
import { goalService, CreateGoalDTO, UpdateGoalDTO } from './goal.service';

async function create(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const goal = await goalService.create(req.body as CreateGoalDTO, userId);
  return successResponse(res, goal, 201);
}

async function findAll(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const goals = await goalService.findAllByUserId(userId);
  return successResponse(res, goals);
}

async function findOne(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const id = req.params.id;
  const goal = await goalService.findById(id, userId);
  return successResponse(res, goal);
}

async function update(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const id = req.params.id;
  const updatedGoal = await goalService.update(id, req.body as UpdateGoalDTO, userId);
  return successResponse(res, updatedGoal);
}

async function remove(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const id = req.params.id;
  await goalService.remove(id, userId);
  return successResponse(res, { id });
}

export const goalController = {
  create,
  findAll,
  findOne,
  update,
  remove,
};
