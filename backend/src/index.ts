import { buildApp } from './app';
import { env } from './config/env';

async function start() {
  const app = await buildApp();

  const shutdown = async (signal: string) => {
    app.log.info({ signal }, 'Shutting down gracefully');
    await app.close();
    process.exit(0);
  };

  process.on('SIGINT', () => void shutdown('SIGINT'));
  process.on('SIGTERM', () => void shutdown('SIGTERM'));

  await app.listen({ port: env.PORT, host: env.HOST });
  app.log.info(`API running on http://${env.HOST}:${env.PORT}`);
}

start().catch((error) => {
  console.error(error);
  process.exit(1);
});
