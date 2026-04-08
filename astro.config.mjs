import { defineConfig } from 'astro/config';

export default defineConfig({
  site: 'https://localbolt.app',
  output: 'static',
  build: {
    // App lives at /app/ as static files — don't process it
    assets: '_astro',
  },
  vite: {
    build: {
      // Keep build output clean
      assetsInlineLimit: 0,
    },
  },
});
