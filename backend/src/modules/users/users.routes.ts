import { FastifyPluginAsync } from 'fastify';

export const userRoutes: FastifyPluginAsync = async (app) => {
  app.get('/me', { preHandler: [app.authenticate] }, async (request) => {
    return {
      id: request.user.sub,
      email: request.user.email,
      role: request.user.role,
      profileCompleted: false
    };
  });
};
