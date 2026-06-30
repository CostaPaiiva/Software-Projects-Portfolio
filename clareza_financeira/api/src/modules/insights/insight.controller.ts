import { Request, Response } from 'express';
import { successResponse } from '../../utils/api-response';
import { insightService } from './insight.service';
import { DashboardQueryDTO } from '../dashboard/dashboard.service';

async function getInsights(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const insights = await insightService.generateInsights(userId, req.query as DashboardQueryDTO);
  return successResponse(res, insights);
}

export const insightController = {
    getInsights,
};
