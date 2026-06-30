
import { PrismaClient, TransactionType } from '@prisma/client';
import bcrypt from 'bcryptjs';

const prisma = new PrismaClient();

async function main() {
  console.log('Start seeding ...');

  // 1. Clean the database
  await prisma.transaction.deleteMany();
  await prisma.budget.deleteMany();
  await prisma.financialGoal.deleteMany();
  await prisma.category.deleteMany();
  await prisma.user.deleteMany();

  console.log('Database cleaned.');

  // 2. Create demo user
  const passwordHash = await bcrypt.hash('123456', 10);
  const user = await prisma.user.create({
    data: {
      email: 'demo@example.com',
      name: 'Usuário Demo',
      passwordHash: passwordHash,
    },
  });
  console.log(`Created user: ${user.name} (${user.email})`);

  // 3. Create categories
  const incomeCategories = await prisma.category.createManyAndReturn({
    data: [
      { name: 'Salário', type: 'INCOME', userId: user.id, color: '#16a34a', icon: 'salary' },
      { name: 'Freelance', type: 'INCOME', userId: user.id, color: '#0ea5e9', icon: 'freelance' },
      { name: 'Investimentos', type: 'INCOME', userId: user.id, color: '#f59e0b', icon: 'investments' },
    ],
  });

  const expenseCategories = await prisma.category.createManyAndReturn({
    data: [
      { name: 'Alimentação', type: 'EXPENSE', userId: user.id, color: '#ef4444', icon: 'food' },
      { name: 'Transporte', type: 'EXPENSE', userId: user.id, color: '#3b82f6', icon: 'transport' },
      { name: 'Moradia', type: 'EXPENSE', userId: user.id, color: '#8b5cf6', icon: 'home' },
      { name: 'Estudos', type: 'EXPENSE', userId: user.id, color: '#10b981', icon: 'studies' },
      { name: 'Lazer', type: 'EXPENSE', userId: user.id, color: '#ec4899', icon: 'leisure' },
      { name: 'Saúde', type: 'EXPENSE', userId: user.id, color: '#d946ef', icon: 'health' },
      { name: 'Outras Despesas', type: 'EXPENSE', userId: user.id, color: '#6b7280', icon: 'others' },
    ]
  });

  const allCategories = [...incomeCategories, ...expenseCategories];
  console.log(`Created ${allCategories.length} categories.`);

  // 4. Create transactions
  const transactions = [];
  const today = new Date();

  // Income
  transactions.push({
    title: 'Salário Mensal',
    amount: 5500.00,
    type: TransactionType.INCOME,
    userId: user.id,
    categoryId: incomeCategories.find(c => c.name === 'Salário')!.id,
    transactionDate: new Date(today.getFullYear(), today.getMonth(), 5),
  });
  transactions.push({
    title: 'Projeto Freelance X',
    amount: 1200.50,
    type: TransactionType.INCOME,
    userId: user.id,
    categoryId: incomeCategories.find(c => c.name === 'Freelance')!.id,
    transactionDate: new Date(today.getFullYear(), today.getMonth(), 15),
  });
    transactions.push({
    title: 'Dividendos Ações',
    amount: 350.75,
    type: TransactionType.INCOME,
    userId: user.id,
    categoryId: incomeCategories.find(c => c.name === 'Investimentos')!.id,
    transactionDate: new Date(today.getFullYear(), today.getMonth(), 20),
  });

  // Expenses
  const expensesData = [
    // Alimentação
    { title: 'Supermercado do Mês', amount: 850.45, category: 'Alimentação', day: 6 },
    { title: 'Almoço Restaurante', amount: 45.90, category: 'Alimentação', day: 8 },
    { title: 'iFood Jantar', amount: 65.00, category: 'Alimentação', day: 12 },
    { title: 'Café da tarde', amount: 25.00, category: 'Alimentação', day: 18 },

    // Transporte
    { title: 'Gasolina', amount: 250.00, category: 'Transporte', day: 7 },
    { title: 'Uber para o trabalho', amount: 28.50, category: 'Transporte', day: 10 },

    // Moradia
    { title: 'Aluguel', amount: 1800.00, category: 'Moradia', day: 10 },
    { title: 'Conta de Luz', amount: 150.80, category: 'Moradia', day: 14 },
    { title: 'Internet', amount: 99.90, category: 'Moradia', day: 12 },

    // Estudos
    { title: 'Curso de Inglês', amount: 350.00, category: 'Estudos', day: 11 },
    { title: 'Livro "Prisma Essentials"', amount: 89.90, category: 'Estudos', day: 19 },

    // Lazer
    { title: 'Cinema', amount: 75.00, category: 'Lazer', day: 14 },
    { title: 'Show', amount: 200.00, category: 'Lazer', day: 22 },
    { title: 'Jantar com amigos', amount: 150.00, category: 'Lazer', day: 25 },

    // Saúde
    { title: 'Consulta Médica', amount: 300.00, category: 'Saúde', day: 9 },
    { title: 'Farmácia', amount: 95.20, category: 'Saúde', day: 9 },

     // Outras Despesas
    { title: 'Presente de Aniversário', amount: 120.00, category: 'Outras Despesas', day: 3 },
  ];

  for (const expense of expensesData) {
    transactions.push({
      title: expense.title,
      amount: expense.amount,
      type: TransactionType.EXPENSE,
      userId: user.id,
      categoryId: expenseCategories.find(c => c.name === expense.category)!.id,
      transactionDate: new Date(today.getFullYear(), today.getMonth(), expense.day),
    });
  }

  await prisma.transaction.createMany({
    data: transactions,
  });
  console.log(`Created ${transactions.length} transactions.`);

  // 5. Create financial goals
  await prisma.financialGoal.createMany({
    data: [
      {
        title: 'Viagem para a Europa',
        targetAmount: 25000.00,
        currentAmount: 7500.00,
        deadline: new Date(today.getFullYear() + 1, 11, 31),
        userId: user.id,
      },
      {
        title: 'Reserva de Emergência',
        targetAmount: 30000.00,
        currentAmount: 15000.00,
        userId: user.id,
      },
    ],
  });
  console.log('Created 2 financial goals.');

  // 6. Create budgets
  const currentMonth = today.getMonth() + 1;
  const currentYear = today.getFullYear();
  await prisma.budget.createMany({
    data: [
      {
        month: currentMonth,
        year: currentYear,
        limitAmount: 1000.00,
        userId: user.id,
        categoryId: expenseCategories.find(c => c.name === 'Alimentação')!.id,
      },
      {
        month: currentMonth,
        year: currentYear,
        limitAmount: 300.00,
        userId: user.id,
        categoryId: expenseCategories.find(c => c.name === 'Transporte')!.id,
      },
      {
        month: currentMonth,
        year: currentYear,
        limitAmount: 400.00,
        userId: user.id,
        categoryId: expenseCategories.find(c => c.name === 'Lazer')!.id,
      },
      {
        month: currentMonth,
        year: currentYear,
        limitAmount: 2200.00,
        userId: user.id,
        categoryId: expenseCategories.find(c => c.name === 'Moradia')!.id,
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

