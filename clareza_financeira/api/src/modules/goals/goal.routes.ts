import { Router } from 'express';
import { goalController } from './goal.controller';

const goalRoutes = Router();

goalRoutes.get('/', goalController.findAll);
goalRoutes.post('/', goalController.create);
goalRoutes.get('/:id', goalController.findOne);
goalRoutes.put('/:id', goalController.update);
goalRoutes.delete('/:id', goalController.remove);

export { goalRoutes };
