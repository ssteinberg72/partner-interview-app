import { defineConfig } from 'vitest/config'
import vue from '@vitejs/plugin-vue'
import RubyPlugin from 'vite-plugin-ruby'

export default defineConfig({
  plugins: [
    vue(),
    RubyPlugin(),
  ],
  test: {
    environment: 'jsdom',
  },
})
