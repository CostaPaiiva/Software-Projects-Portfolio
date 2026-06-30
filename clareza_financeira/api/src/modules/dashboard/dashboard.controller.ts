import { Request, Response } from 'express';
import { successResponse } from '../../utils/api-response';
import { dashboardService, DashboardQueryDTO } from './dashboard.service';

async function getSummary(req: Request, res: Response) {
  const userId = (req as any).user.id;
  const summary = await dashboardService.getSummary(userId, req.query as DashboardQueryDTO);
  return successResponse(res, summary);
}

export const dashboardController = {
  getSummary,
};
