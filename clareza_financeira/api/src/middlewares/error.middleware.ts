import { Request, Response, NextFunction } from 'express';
import { ZodError } from 'zod';
import { ApiResponse } from '../utils/api-response';
import { env } from '../config/env';

export function errorMiddleware(
  err: Error,
  req: Request,
  res: Response,
  next: NextFunction
) {
  if (err instanceof ZodError) {
    return ApiResponse.error(
      res,
      'Validation error',
      400
    );
  }

  if (env.NODE_ENV !== 'production') {
    console.error(err);
  } else {
    // Here you would log to an external service like Sentry, DataDog, etc.
  }

  return ApiResponse.error(res, 'Internal server error', 500);
}
