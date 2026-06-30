import { Request, Response } from 'express';
import { authService, LoginDTO, RegisterDTO } from './auth.service';

async function register(req: Request, res: Response) {
  try {
    const user = await authService.register(req.body as RegisterDTO);
    return res.status(201).json(user);
  } catch (error) {
    if (error instanceof Error) {
      return res.status(400).json({ message: error.message });
    }
    return res.status(500).json({ message: 'Internal server error' });
  }
}

async function login(req: Request, res: Response) {
  try {
    const result = await authService.login(req.body as LoginDTO);
    return res.status(200).json(result);
  } catch (error) {
    if (error instanceof Error) {
      return res.status(401).json({ message: error.message });
    }
    return res.status(500).json({ message: 'Internal server error' });
  }
}

async function getMe(req: Request, res: Response) {
  // The user object is attached to the request by the auth middleware
  const user = (req as any).user;
  return res.status(200).json(user);
}

export const authController = {
  register,
  login,
  getMe,
};
