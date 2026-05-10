import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'
import path from 'path'

export default defineConfig({
  base: './',
  plugins: [vue()],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, 'src')
    }
  },
  server: {
    port: 8180,
    proxy: {
      // 代理所有 API 请求到后端
      '/ssml1ro4': {
        target: 'http://localhost:8080',
        changeOrigin: true
      }
    }
  },
  // 打包输出到 dist 目录
  build: {
    outDir: 'dist',
    assetsDir: 'assets'
  }
})
