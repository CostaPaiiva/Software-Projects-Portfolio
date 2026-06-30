import { Router } from 'express';
import { authRoutes } from '../modules/auth/auth.routes';
import { categoryRoutes } from '../modules/categories/category.routes';
import { transactionRoutes } from '../modules/transactions/transaction.routes';
import { dashboardRoutes } from '../modules/dashboard/dashboard.routes';
import { authMiddleware } from '../middlewares/auth.middleware';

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

// Protected routes
router.use('/categories', authMiddleware, categoryRoutes);
router.use('/transactions', authMiddleware, transactionRoutes);
router.use('/dashboard', authMiddleware, dashboardRoutes);


export { router as appRoutes };
