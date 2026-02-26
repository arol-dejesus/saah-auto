import { FastifyPluginAsync, FastifyRequest, FastifyReply } from 'fastify';
import { z } from 'zod';
import bcrypt from 'bcryptjs';
import { sendOtpEmail } from '../../utils/mailer';

const registerSchema = z.object({
  email: z.string().email(),
  password: z.string().min(6),
  role: z.enum(['BUYER', 'SELLER']).default('BUYER'),
  fullName: z.string().optional(),
  phone: z.string().optional()
});

const verifyOtpSchema = z.object({
  email: z.string().email(),
  otp: z.string().length(6)
});

const loginSchema = z.object({
  email: z.string().email(),
  password: z.string().min(6),
  role: z.enum(['BUYER', 'SELLER', 'ADMIN']).default('BUYER')
});

const refreshSchema = z.object({
  refreshToken: z.string().min(10)
});

export const authRoutes: FastifyPluginAsync = async (app) => {
  app.post('/register', async (request: FastifyRequest, reply: FastifyReply) => {
    const payload = registerSchema.parse(request.body);

    const existingUser = await app.prisma.user.findUnique({
      where: { email: payload.email }
    });

    if (existingUser) {
      if (existingUser.isActive) {
        return reply.code(400).send({ message: 'User already exists' });
      }
      // If user exists but is not active, resend OTP
      const passwordHash = await bcrypt.hash(payload.password, 10);
      await app.prisma.user.update({
        where: { id: existingUser.id },
        data: {
          passwordHash,
          role: payload.role,
          fullName: payload.fullName,
          phone: payload.phone
        }
      });
    } else {
      const passwordHash = await bcrypt.hash(payload.password, 10);
      await app.prisma.user.create({
        data: {
          email: payload.email,
          passwordHash,
          role: payload.role,
          fullName: payload.fullName,
          phone: payload.phone,
          isActive: false // requires OTP verification
        }
      });
    }

    const otp = Math.floor(100000 + Math.random() * 900000).toString();
    await app.redis.setex(`otp:${payload.email}`, 600, otp); // valid 10 min
    await sendOtpEmail(payload.email, otp);

    return reply.send({ message: 'Registration successful. Please verify OTP sent to email.' });
  });

  app.post('/verify-otp', async (request: FastifyRequest, reply: FastifyReply) => {
    const payload = verifyOtpSchema.parse(request.body);

    const storedOtp = await app.redis.get(`otp:${payload.email}`);
    if (!storedOtp || storedOtp !== payload.otp) {
      return reply.code(400).send({ message: 'Invalid or expired OTP' });
    }

    const user = await app.prisma.user.findUnique({
      where: { email: payload.email }
    });

    if (!user) {
      return reply.code(404).send({ message: 'User not found' });
    }

    await app.prisma.user.update({
      where: { id: user.id },
      data: { isActive: true }
    });

    await app.redis.del(`otp:${payload.email}`);

    // If seller profile logic needs to be attached, we could do it here later
    // if (user.role === 'SELLER') {
    //   await app.prisma.sellerProfile.upsert({ ... })
    // }

    return reply.send({ message: 'OTP verified successfully. You can now log in.' });
  });

  app.post('/login', async (request: FastifyRequest, reply: FastifyReply) => {
    const payload = loginSchema.parse(request.body);

    const user = await app.prisma.user.findUnique({
      where: { email: payload.email }
    });

    if (!user) {
      return reply.code(401).send({ message: 'Invalid credentials' });
    }

    const isMatch = await bcrypt.compare(payload.password, user.passwordHash);
    if (!isMatch) {
      return reply.code(401).send({ message: 'Invalid credentials' });
    }

    if (!user.isActive) {
      return reply.code(403).send({ message: 'Account is not verified yet. Please request a new OTP.' });
    }

    const accessToken = app.jwt.sign(
      {
        sub: user.id,
        email: user.email,
        role: user.role
      },
      { expiresIn: '15m' }
    );

    const refreshToken = app.jwt.sign(
      {
        sub: user.id,
        type: 'refresh'
      },
      { expiresIn: '30d' }
    );

    return reply.send({
      accessToken,
      refreshToken,
      user: {
        id: user.id,
        email: user.email,
        role: user.role,
        fullName: user.fullName
      }
    });
  });

  app.post('/refresh', async (request: FastifyRequest, reply: FastifyReply) => {
    const payload = refreshSchema.parse(request.body);

    try {
      const decoded = await app.jwt.verify<{ sub: string; type: string }>(payload.refreshToken);
      if (decoded.type !== 'refresh') {
        return reply.code(401).send({ message: 'Invalid token type' });
      }

      const user = await app.prisma.user.findUnique({
        where: { id: decoded.sub }
      });

      if (!user || !user.isActive) {
        return reply.code(401).send({ message: 'User is invalid or inactive' });
      }

      const accessToken = app.jwt.sign(
        {
          sub: user.id,
          email: user.email,
          role: user.role
        },
        { expiresIn: '15m' }
      );

      return reply.send({ accessToken });
    } catch {
      return reply.code(401).send({ message: 'Invalid refresh token' });
    }
  });
};
