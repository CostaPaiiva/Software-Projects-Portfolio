import { Router } from 'express';
import { dashboardController } from './dashboard.controller';

const dashboardRoutes = Router();

dashboardRoutes.get('/summary', dashboardController.getSummary);

export { dashboardRoutes };
