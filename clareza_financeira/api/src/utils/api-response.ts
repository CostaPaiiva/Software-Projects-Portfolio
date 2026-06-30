import { Response } from 'express';

interface IApiResponse<T> {
  success: boolean;
  message: string;
  data: T | null;
}

export class ApiResponse {
  static success<T>(res: Response, message: string, data: T, statusCode = 200) {
    const response: IApiResponse<T> = {
      success: true,
      message,
      data,
    };
    return res.status(statusCode).json(response);
  }

  static error(res: Response, message: string, statusCode = 500) {
    const response: IApiResponse<null> = {
      success: false,
      message,
      data: null,
    };
    return res.status(statusCode).json(response);
  }
}
