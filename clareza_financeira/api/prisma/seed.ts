import { PrismaClient, TransactionType } from '@prisma/client';
import bcrypt from 'bcryptjs';

const prisma = new PrismaClient();

async function main() {
  console.log('Start seeding ...');

  await prisma.transaction.deleteMany();
  await prisma.budget.deleteMany();
  await prisma.financialGoal.deleteMany();
  await prisma.category.deleteMany();
  await prisma.user.deleteMany();

  console.log('Database cleaned.');

  const passwordHash = await bcrypt.hash('123456', 10);

  const user = await prisma.user.create({
    data: {
      email: 'teste@gmail.com',
      name: 'Usuario Demo',
      passwordHash,
    },
  });

  await prisma.user.create({
    data: {
      email: 'demo@example.com',
      name: 'Usuario Demo 2',
      passwordHash,
    },
  });

  console.log(`Created user: ${user.name} (${user.email})`);

  const incomeCategories = await Promise.all([
    prisma.category.create({
      data: { name: 'Salario', type: TransactionType.INCOME, userId: user.id, color: '#16a34a', icon: 'salary' },
    }),
    prisma.category.create({
      data: { name: 'Freelance', type: TransactionType.INCOME, userId: user.id, color: '#0ea5e9', icon: 'freelance' },
    }),
    prisma.category.create({
      data: { name: 'Investimentos', type: TransactionType.INCOME, userId: user.id, color: '#f59e0b', icon: 'investments' },
    }),
  ]);

  const expenseCategories = await Promise.all([
    prisma.category.create({
      data: { name: 'Alimentacao', type: TransactionType.EXPENSE, userId: user.id, color: '#ef4444', icon: 'food' },
    }),
    prisma.category.create({
      data: { name: 'Transporte', type: TransactionType.EXPENSE, userId: user.id, color: '#3b82f6', icon: 'transport' },
    }),
    prisma.category.create({
      data: { name: 'Moradia', type: TransactionType.EXPENSE, userId: user.id, color: '#8b5cf6', icon: 'home' },
    }),
    prisma.category.create({
      data: { name: 'Estudos', type: TransactionType.EXPENSE, userId: user.id, color: '#10b981', icon: 'studies' },
    }),
    prisma.category.create({
      data: { name: 'Lazer', type: TransactionType.EXPENSE, userId: user.id, color: '#ec4899', icon: 'leisure' },
    }),
    prisma.category.create({
      data: { name: 'Saude', type: TransactionType.EXPENSE, userId: user.id, color: '#d946ef', icon: 'health' },
    }),
    prisma.category.create({
      data: { name: 'Outras Despesas', type: TransactionType.EXPENSE, userId: user.id, color: '#6b7280', icon: 'others' },
    }),
  ]);

  console.log(`Created ${incomeCategories.length + expenseCategories.length} categories.`);

  const allCategories = [...incomeCategories, ...expenseCategories];
  const findCategory = (name: string) => {
    const category = allCategories.find((item) => item.name === name);
    if (!category) {
      throw new Error(`Category not found: ${name}`);
    }
    return category;
  };

  const today = new Date();
  const transactions = [
    {
      title: 'Salario Mensal',
      amount: 5500.0,
      type: TransactionType.INCOME,
      userId: user.id,
      categoryId: findCategory('Salario').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 5),
    },
    {
      title: 'Projeto Freelance X',
      amount: 1200.5,
      type: TransactionType.INCOME,
      userId: user.id,
      categoryId: findCategory('Freelance').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 15),
    },
    {
      title: 'Dividendos Acoes',
      amount: 350.75,
      type: TransactionType.INCOME,
      userId: user.id,
      categoryId: findCategory('Investimentos').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 20),
    },
    {
      title: 'Supermercado do Mes',
      amount: 850.45,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Alimentacao').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 6),
    },
    {
      title: 'Almoco Restaurante',
      amount: 45.9,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Alimentacao').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 8),
    },
    {
      title: 'iFood Jantar',
      amount: 65.0,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Alimentacao').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 12),
    },
    {
      title: 'Cafe da tarde',
      amount: 25.0,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Alimentacao').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 18),
    },
    {
      title: 'Gasolina',
      amount: 250.0,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Transporte').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 7),
    },
    {
      title: 'Uber para o trabalho',
      amount: 28.5,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Transporte').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 10),
    },
    {
      title: 'Aluguel',
      amount: 1800.0,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Moradia').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 10),
    },
    {
      title: 'Conta de Luz',
      amount: 150.8,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Moradia').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 14),
    },
    {
      title: 'Internet',
      amount: 99.9,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Moradia').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 12),
    },
    {
      title: 'Curso de Ingles',
      amount: 350.0,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Estudos').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 11),
    },
    {
      title: 'Livro Prisma Essentials',
      amount: 89.9,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Estudos').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 19),
    },
    {
      title: 'Cinema',
      amount: 75.0,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Lazer').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 14),
    },
    {
      title: 'Show',
      amount: 200.0,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Lazer').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 22),
    },
    {
      title: 'Jantar com amigos',
      amount: 150.0,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Lazer').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 25),
    },
    {
      title: 'Consulta Medica',
      amount: 300.0,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Saude').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 9),
    },
    {
      title: 'Farmacia',
      amount: 95.2,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Saude').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 9),
    },
    {
      title: 'Presente de Aniversario',
      amount: 120.0,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: findCategory('Outras Despesas').id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), 3),
    },
  ];

  await prisma.transaction.createMany({ data: transactions });
  console.log(`Created ${transactions.length} transactions.`);

  await prisma.financialGoal.createMany({
    data: [
      {
        title: 'Viagem para a Europa',
        targetAmount: 25000.0,
        currentAmount: 7500.0,
        deadline: new Date(today.getFullYear() + 1, 11, 31),
        userId: user.id,
      },
      {
        title: 'Reserva de Emergencia',
        targetAmount: 30000.0,
        currentAmount: 15000.0,
        userId: user.id,
      },
    ],
  });
  console.log('Created 2 financial goals.');

  const currentMonth = today.getMonth() + 1;
  const currentYear = today.getFullYear();
  await prisma.budget.createMany({
    data: [
      {
        month: currentMonth,
        year: currentYear,
        limitAmount: 1000.0,
        userId: user.id,
        categoryId: findCategory('Alimentacao').id,
      },
      {
        month: currentMonth,
        year: currentYear,
        limitAmount: 300.0,
        userId: user.id,
        categoryId: findCategory('Transporte').id,
      },
      {
        month: currentMonth,
        year: currentYear,
        limitAmount: 400.0,
        userId: user.id,
        categoryId: findCategory('Lazer').id,
      },
      {
        month: currentMonth,
        year: currentYear,
        limitAmount: 2200.0,
        userId: user.id,
        categoryId: findCategory('Moradia').id,
      },
    ],
  });
  console.log('Created 4 budgets.');

  console.log('Seeding finished.');
}

main()
  .catch((e) => {
    console.error(e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
