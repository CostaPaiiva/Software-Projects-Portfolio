import { Router } from 'express';
import { authRoutes } from '../modules/auth/auth.routes';

const router = Router();

// Health check
router.get('/health', (req, res) => {
  return res.status(200).json({
    status: 'ok',
    app: 'Clareza Financeira API',
  });
});

// Auth routes
router.use('/auth', authRoutes);


export { router as appRoutes };
