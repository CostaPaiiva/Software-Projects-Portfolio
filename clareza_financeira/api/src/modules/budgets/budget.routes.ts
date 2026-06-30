import { Router } from 'express';
import { budgetController } from './budget.controller';

const budgetRoutes = Router();

budgetRoutes.get('/', budgetController.findAll);
budgetRoutes.post('/', budgetController.create);
budgetRoutes.get('/:id', budgetController.findOne);
budgetRoutes.put('/:id', budgetController.update);
budgetRoutes.delete('/:id', budgetController.remove);

export { budgetRoutes };
