import { Request, Response } from 'express';
import { successResponse } from '../../utils/api-response';
import { categoryService, CreateCategoryDTO, UpdateCategoryDTO } from './category.service';

async function create(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const category = await categoryService.create(req.body as CreateCategoryDTO, userId);
  return successResponse(res, category, 201);
}

async function findAll(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const categories = await categoryService.findAllByUserId(userId);
  return successResponse(res, categories);
}

async function findOne(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const id = req.params.id;
  const category = await categoryService.findById(id, userId);
  return successResponse(res, category);
}

async function update(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const id = req.params.id;
  const updatedCategory = await categoryService.update(id, req.body as UpdateCategoryDTO, userId);
  return successResponse(res, updatedCategory);
}

async function remove(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const id = req.params.id;
  await categoryService.remove(id, userId);
  return successResponse(res, { id }, 200); // Or use 204 No Content
}

export const categoryController = {
  create,
  findAll,
  findOne,
  update,
  remove,
};
