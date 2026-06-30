import { Request, Response } from 'express';
import { successResponse } from '../../utils/api-response';
import { transactionService, CreateTransactionDTO, UpdateTransactionDTO, TransactionQueryDTO } from './transaction.service';

async function create(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const transaction = await transactionService.create(req.body as CreateTransactionDTO, userId);
  return successResponse(res, transaction, 201);
}

async function findAll(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const transactions = await transactionService.findAllByUserId(userId, req.query as TransactionQueryDTO);
  return successResponse(res, transactions);
}

async function findOne(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const id = req.params.id;
  const transaction = await transactionService.findById(id, userId);
  return successResponse(res, transaction);
}

async function update(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const id = req.params.id;
  const updatedTransaction = await transactionService.update(id, req.body as UpdateTransactionDTO, userId);
  return successResponse(res, updatedTransaction);
}

async function remove(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const id = req.params.id;
  await transactionService.remove(id, userId);
  return successResponse(res, { id });
}

export const transactionController = {
  create,
  findAll,
  findOne,
  update,
  remove,
};
