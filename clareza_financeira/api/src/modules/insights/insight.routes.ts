import { Router } from 'express';
import { insightController } from './insight.controller';

const insightRoutes = Router();

insightRoutes.get('/', insightController.getInsights);

export { insightRoutes };
