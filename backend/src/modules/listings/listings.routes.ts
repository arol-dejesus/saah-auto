import { FastifyPluginAsync } from 'fastify';
import { z } from 'zod';

const querySchema = z.object({
  limit: z.coerce.number().min(1).max(50).default(20),
  cursor: z.string().optional(),
  city: z.string().optional(),
  minPrice: z.coerce.number().optional(),
  maxPrice: z.coerce.number().optional()
});

const createListingSchema = z.object({
  title: z.string().min(4),
  make: z.string().min(2),
  model: z.string().min(1),
  year: z.number().int().min(1980).max(2100),
  priceCents: z.number().int().positive(),
  mileage: z.number().int().nonnegative(),
  city: z.string().min(2),
  state: z.string().min(2),
  description: z.string().min(10).max(5000)
});

export const listingRoutes: FastifyPluginAsync = async (app) => {
  app.get('/', async (request) => {
    const query = querySchema.parse(request.query);

    // TODO: Replace with Prisma query using keyset pagination and indexes
    return {
      items: [
        {
          id: 'lst_1',
          title: '2020 Honda Civic EX',
          make: 'Honda',
          model: 'Civic EX',
          year: 2020,
          priceCents: 1850000,
          mileage: 45000,
          city: 'San Francisco',
          state: 'CA',
          status: 'ACTIVE'
        }
      ],
      nextCursor: query.cursor ? undefined : 'lst_1'
    };
  });

  app.post(
    '/',
    { preHandler: [app.authenticate, app.authorize(['SELLER', 'ADMIN'])] },
    async (request, reply) => {
      const body = createListingSchema.parse(request.body);

      // TODO: Replace with transactional DB write + async media pipeline
      return reply.code(201).send({
        id: 'lst_new',
        sellerId: request.user.sub,
        status: 'PENDING_REVIEW',
        ...body
      });
    }
  );
};
