import express from 'express';
import cors from 'cors';
import { appRoutes } from './routes';
import { errorMiddleware } from './middlewares/error.middleware';

const app = express();

app.use(express.json());

// Simple CORS for development
app.use(cors());

app.use('/api', appRoutes);

app.use(errorMiddleware);

export { app };
