import { Request, Response, NextFunction } from 'express';
import jwt from 'jsonwebtoken';
import { env } from '../config/env';
import { authService } from '../modules/auth/auth.service';
import { AppError } from '../utils/app-error';

export async function authMiddleware(
  req: Request,
  res: Response,
  next: NextFunction
) {
  const authHeader = req.headers.authorization;

  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    throw new AppError('Token not provided', 401);
  }

  const token = authHeader.split(' ')[1];

  try {
    const decoded = jwt.verify(token, env.JWT_SECRET) as { userId: string };
    const user = await authService.getUserById(decoded.userId);

    if (!user) {
      throw new AppError('Invalid user', 401);
    }

    // Attach user to the request object
    (req as any).user = user;
    next();
  } catch (error) {
    throw new AppError('Invalid or expired token', 401);
  }
}
