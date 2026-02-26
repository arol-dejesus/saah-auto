import 'fastify';
import type { FastifyReply, FastifyRequest } from 'fastify';

export type UserRole = 'BUYER' | 'SELLER' | 'ADMIN';

declare module 'fastify' {
  interface FastifyInstance {
    authenticate: (request: FastifyRequest, reply: FastifyReply) => Promise<void>;
    authorize: (roles: UserRole[]) => (request: FastifyRequest, reply: FastifyReply) => Promise<void>;
  }

  interface FastifyRequest {
    user: {
      sub: string;
      email: string;
      role: UserRole;
      iat?: number;
      exp?: number;
    };
  }
}
