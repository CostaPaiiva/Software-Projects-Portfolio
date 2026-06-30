import { Router } from 'express';
import { categoryController } from './category.controller';

const categoryRoutes = Router();

categoryRoutes.get('/', categoryController.findAll);
categoryRoutes.post('/', categoryController.create);
categoryRoutes.get('/:id', categoryController.findOne);
categoryRoutes.put('/:id', categoryController.update);
categoryRoutes.delete('/:id', categoryController.remove);

export { categoryRoutes };
