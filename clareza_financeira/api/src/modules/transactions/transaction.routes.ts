import { Router } from 'express';
import { transactionController } from './transaction.controller';

const transactionRoutes = Router();

transactionRoutes.get('/', transactionController.findAll);
transactionRoutes.post('/', transactionController.create);
transactionRoutes.get('/:id', transactionController.findOne);
transactionRoutes.put('/:id', transactionController.update);
transactionRoutes.delete('/:id', transactionController.remove);

export { transactionRoutes };
