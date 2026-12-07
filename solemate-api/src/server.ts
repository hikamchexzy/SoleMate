// src/server.ts
import app from './app';
import { testConnection } from './config/db';
import { env } from './config/env';

(async (): Promise<void> => {
  await testConnection();

  app.listen(env.PORT , '0.0.0.0' , () => {
    console.log(`🚀 Server berjalan di http://localhost:${env.PORT}`);
    console.log(`🌍 Mode: ${env.NODE_ENV}`);
  });
})();