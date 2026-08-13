import { defineConfig } from 'vite';
import { resolve } from 'path';

export default defineConfig({
  build: {
    rollupOptions: {
      input: {
        main: resolve(__dirname, 'index.html'),
        menu: resolve(__dirname, 'menu.html'),
        about: resolve(__dirname, 'about.html'),
        chefs: resolve(__dirname, 'chefs.html'),
        gallery: resolve(__dirname, 'gallery.html'),
        reserve: resolve(__dirname, 'reserve.html'),
      },
    },
  },
});
