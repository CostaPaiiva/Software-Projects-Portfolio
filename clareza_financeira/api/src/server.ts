import { app } from './app';
import { env } from './config/env';

app
  .listen(env.PORT, '0.0.0.0', () => {
    console.log(`HTTP server running on http://localhost:${env.PORT}`);
  })
  .on('error', (error) => {
    console.error('Error starting server:', error);
    process.exit(1);
  });
