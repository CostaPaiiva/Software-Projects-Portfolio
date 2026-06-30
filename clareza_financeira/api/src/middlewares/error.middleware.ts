import { Request, Response, NextFunction } from 'express';
import { ZodError } from 'zod';
import { errorResponse } from '../utils/api-response';
import { AppError } from '../utils/app-error';
import { env } from '../config/env';

export function errorMiddleware(
  err: Error,
  req: Request,
  res: Response,
  // eslint-disable-next-line @typescript-eslint/no-unused-vars
  next: NextFunction
) {
  if (env.NODE_ENV !== 'production') {
    console.error(err);
  } else {
    // In production, you would log to an external service like Sentry, DataDog, etc.
  }

  if (err instanceof AppError) {
    return errorResponse(res, err.message, err.statusCode);
  }

  if (err instanceof ZodError) {
    const message = err.errors.map((error) => `${error.path.join('.')} - ${error.message}`).join(', ');
    return errorResponse(res, `Validation error: ${message}`, 400);
  }

  return errorResponse(res, 'Internal server error', 500);
}
