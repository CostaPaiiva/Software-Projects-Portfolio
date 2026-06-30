import { Request, Response } from 'express';
import { authService, LoginDTO, RegisterDTO } from './auth.service';
import { successResponse } from '../../utils/api-response';

async function register(req: Request, res: Response) {
  const user = await authService.register(req.body as RegisterDTO);
  return successResponse(res, user, 201);
}

async function login(req: Request, res: Response) {
  const result = await authService.login(req.body as LoginDTO);
  return successResponse(res, result);
}

async function getMe(req: Request, res: Response) {
  // The user object is attached to the request by the auth middleware
  const user = (req as any).user;
  return successResponse(res, user);
}

export const authController = {
  register,
  login,
  getMe,
};
