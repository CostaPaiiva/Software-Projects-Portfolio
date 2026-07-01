import bcrypt from 'bcryptjs';
import jwt from 'jsonwebtoken';
import { z } from 'zod';
import { env } from '../../config/env';
import { prisma } from '../../lib/prisma';
import { AppError } from '../../utils/app-error';

const RegisterSchema = z.object({
  name: z.string().min(3, { message: "Name must be at least 3 characters long" }),
  email: z.string().email({ message: "Invalid email format" }),
  password: z.string().min(6, { message: "Password must be at least 6 characters long" }),
});

const LoginSchema = z.object({
  email: z.string().email(),
  password: z.string().min(6),
});

export type RegisterDTO = z.infer<typeof RegisterSchema>;
export type LoginDTO = z.infer<typeof LoginSchema>;

// Omit passwordHash from user object
const selectUser = {
  id: true,
  name: true,
  email: true,
  createdAt: true,
  updatedAt: true,
};

async function register(data: RegisterDTO) {
  // The validation is now implicitly handled by the error middleware
  const { name, password } = RegisterSchema.parse(data);
  const email = data.email.trim().toLowerCase();

  const existingUser = await prisma.user.findUnique({ where: { email } });
  if (existingUser) {
    throw new AppError('User with this email already exists', 409); // 409 Conflict
  }

  const passwordHash = await bcrypt.hash(password, 10);

  const user = await prisma.user.create({
    data: { name, email, passwordHash },
    select: selectUser,
  });

  return user;
}

async function login(credentials: LoginDTO) {
  const { password } = LoginSchema.parse(credentials);
  const email = credentials.email.trim().toLowerCase();

  const userWithPassword = await prisma.user.findUnique({ where: { email } });
  if (!userWithPassword) {
    throw new AppError('Invalid email or password', 401);
  }

  const isPasswordValid = await bcrypt.compare(password, userWithPassword.passwordHash);
  if (!isPasswordValid) {
    throw new AppError('Invalid email or password', 401);
  }

  const token = jwt.sign({ userId: userWithPassword.id }, env.JWT_SECRET, {
    expiresIn: '7d',
  });

  // eslint-disable-next-line @typescript-eslint/no-unused-vars
  const { passwordHash, ...user } = userWithPassword;

  return {
    user,
    token,
  };
}

async function getUserById(id: string) {
    return prisma.user.findUnique({ where: { id }, select: selectUser });
}


export const authService = {
  register,
  login,
  getUserById
};
