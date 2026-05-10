<template>
  <div class="main-layout">
    <header class="header">
      <div class="nav-container">
        <div class="logo" @click="$router.push('/')">
          <h2>{{ projectName }}</h2>
        </div>
        
        <el-menu
          mode="horizontal"
          :default-active="activeMenu"
          class="nav-menu"
          :ellipsis="false"
          router
        >
          <el-menu-item index="/home">首页</el-menu-item>
          <el-menu-item v-for="nav in navList" :key="nav.path" :index="nav.path">
            {{ nav.name }}
          </el-menu-item>
        </el-menu>

        <div class="user-action">
          <template v-if="isLoggedIn">
            <el-dropdown @command="handleCommand">
              <span class="el-dropdown-link">
                欢迎您，{{ username }}
                <el-icon class="el-icon--right"><arrow-down /></el-icon>
              </span>
              <template #dropdown>
                <el-dropdown-menu>
                  <el-dropdown-item command="center">个人中心</el-dropdown-item>
                  <el-dropdown-item v-if="isAdmin" command="admin">进入后台</el-dropdown-item>
                  <el-dropdown-item divided command="logout">退出登录</el-dropdown-item>
                </el-dropdown-menu>
              </template>
            </el-dropdown>
          </template>
          <template v-else>
            <el-button type="primary" link @click="$router.push('/login')">登录 / 注册</el-button>
          </template>
        </div>
      </div>
    </header>

    <main class="main-content">
      <router-view v-slot="{ Component }">
        <transition name="page" mode="out-in">
          <component :is="Component" />
        </transition>
      </router-view>
    </main>

    <footer class="footer">
      <p>&copy; {{ currentYear }} {{ projectName }}. All rights reserved.</p>
    </footer>
  </div>
</template>

<script setup>
import { computed, ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ArrowDown } from '@element-plus/icons-vue'
import { projectName, indexNav } from '../utils/config'
import { clearAuth, getRole } from '../utils/auth'
import { ElMessage } from 'element-plus'

const route = useRoute()
const router = useRouter()

const navList = ref(indexNav)
const isLoggedIn = ref(false)
const username = ref('')
const isAdmin = computed(() => getRole() === '管理员')
const currentYear = new Date().getFullYear()

const activeMenu = computed(() => {
  const path = route.path
  if (path === '/') return '/home'
  // Handle sub-routes highlighting matching the parent nav
  const matchedNav = indexNav.find(nav => path.startsWith(nav.path))
  return matchedNav ? matchedNav.path : path
})

onMounted(() => {
  checkLoginStatus()
})

const checkLoginStatus = () => {
  const token = localStorage.getItem('Token')
  if (token) {
    isLoggedIn.value = true
    username.value = localStorage.getItem('adminName') || '用户'
  } else {
    isLoggedIn.value = false
    username.value = ''
  }
}

const handleCommand = (command) => {
  if (command === 'logout') {
    clearAuth()
    isLoggedIn.value = false
    ElMessage.success('已退出登录')
    router.push('/login')
  } else if (command === 'center') {
    router.push('/center')
  } else if (command === 'admin') {
    router.push('/admin/home')
  }
}
</script>

<style scoped>
.main-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.header {
  background-color: var(--bg-card);
  box-shadow: var(--shadow-sm);
  position: sticky;
  top: 0;
  z-index: 100;
}

.nav-container {
  max-width: 1200px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 60px;
  padding: 0 20px;
}

.logo {
  cursor: pointer;
  color: var(--primary-color);
  white-space: nowrap;
}

.logo h2 {
  margin: 0;
  font-size: 20px;
  font-weight: 600;
}

.nav-menu {
  flex: 1;
  border-bottom: none;
  justify-content: center;
}

.el-menu--horizontal > .el-menu-item {
  font-size: 16px;
  height: 60px;
  line-height: 60px;
}

.el-menu--horizontal > .el-menu-item.is-active {
  border-bottom: 2px solid var(--primary-color) !important;
  color: var(--primary-color) !important;
}

.user-action {
  white-space: nowrap;
  margin-left: 20px;
}

.el-dropdown-link {
  cursor: pointer;
  color: var(--text-primary);
  display: flex;
  align-items: center;
}

.el-dropdown-link:hover {
  color: var(--primary-color);
}

.main-content {
  flex: 1;
  background-color: var(--bg-page);
}

.footer {
  background-color: #2c3e50;
  color: #fff;
  text-align: center;
  padding: 24px 0;
  margin-top: 40px;
}

.footer p {
  opacity: 0.8;
  font-size: 14px;
}
</style>
