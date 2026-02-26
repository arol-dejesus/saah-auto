import { FastifyPluginAsync } from 'fastify';
import { z } from 'zod';

const sendMessageSchema = z.object({
  conversationId: z.string().min(3),
  content: z.string().min(1).max(2000)
});

export const chatRoutes: FastifyPluginAsync = async (app) => {
  app.get('/conversations', { preHandler: [app.authenticate] }, async () => {
    // TODO: Replace with DB query optimized for unread + last_message index
    return {
      items: [
        {
          id: 'conv_1',
          listingId: 'lst_1',
          lastMessage: 'Hello, still available?',
          unreadCount: 2,
          updatedAt: new Date().toISOString()
        }
      ]
    };
  });

  app.post('/messages', { preHandler: [app.authenticate] }, async (request, reply) => {
    const body = sendMessageSchema.parse(request.body);

    // TODO: Persist message + publish to websocket + push notification job
    return reply.code(201).send({
      id: 'msg_1',
      senderId: request.user.sub,
      conversationId: body.conversationId,
      content: body.content,
      createdAt: new Date().toISOString()
    });
  });
};
