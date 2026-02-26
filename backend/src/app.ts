import Fastify from 'fastify';
import cors from '@fastify/cors';
import rateLimit from '@fastify/rate-limit';
import { env } from './config/env';
import { authPlugin } from './plugins/auth';
import { prismaPlugin } from './plugins/prisma';
import { redisPlugin } from './plugins/redis';
import { healthRoutes } from './modules/health/health.routes';
import { authRoutes } from './modules/auth/auth.routes';
import { userRoutes } from './modules/users/users.routes';
import { listingRoutes } from './modules/listings/listings.routes';
import { chatRoutes } from './modules/chat/chat.routes';

export async function buildApp() {
  const app = Fastify({
    logger: {
      level: env.NODE_ENV === 'production' ? 'info' : 'debug'
    }
  });

  await app.register(cors, {
    origin: env.CORS_ORIGIN === '*' ? true : env.CORS_ORIGIN.split(',')
  });

  await app.register(rateLimit, {
    max: 120,
    timeWindow: '1 minute'
  });

  await app.register(authPlugin);
  await app.register(prismaPlugin);
  await app.register(redisPlugin);

  app.register(healthRoutes, { prefix: '/v1/health' });
  app.register(authRoutes, { prefix: '/v1/auth' });
  app.register(userRoutes, { prefix: '/v1/users' });
  app.register(listingRoutes, { prefix: '/v1/listings' });
  app.register(chatRoutes, { prefix: '/v1/chat' });

  return app;
}
