<template>
  <div class="app-wrapper" :class="{ 'sidebar-collapsed': isCollapse }">
    <div class="sidebar-container">
      <div class="logo-container">
        <h3>{{ projectName }}</h3>
      </div>
      <el-menu
        :default-active="activeMenu"
        :collapse="isCollapse"
        background-color="#304156"
        text-color="#bfcbd9"
        active-text-color="#409EFF"
        router
      >
        <el-menu-item index="/admin/home">
          <el-icon><HomeFilled /></el-icon>
          <template #title>首页</template>
        </el-menu-item>
        
        <el-sub-menu v-for="(menu, index) in userMenus" :key="index" :index="menu.menu">
          <template #title>
            <el-icon><Menu /></el-icon>
            <span>{{ menu.menu }}</span>
          </template>
          <el-menu-item 
            v-for="(child, childIndex) in menu.child" 
            :key="childIndex" 
            :index="`/admin/${child.tableName}`"
          >
            {{ child.menu }}
          </el-menu-item>
        </el-sub-menu>
      </el-menu>
    </div>

    <div class="main-container">
      <div class="navbar">
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/admin/home' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item v-if="$route.meta.title">{{ $route.meta.title }}</el-breadcrumb-item>
        </el-breadcrumb>
        <div class="right-menu">
          <el-dropdown @command="handleCommand">
            <span class="el-dropdown-link">
              {{ adminName }}<el-icon class="el-icon--right"><arrow-down /></el-icon>
            </span>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="center">个人信息</el-dropdown-item>
                <el-dropdown-item command="updatePassword">修改密码</el-dropdown-item>
                <el-dropdown-item command="logout" divided>退出登录</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </div>

      <div class="app-main">
        <router-view />
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessageBox } from 'element-plus'
import { HomeFilled, Menu, ArrowDown } from '@element-plus/icons-vue'
import storage from '@/utils/admin-storage'
import menu from '@/utils/admin-menu'

const router = useRouter()
const route = useRoute()

const isCollapse = ref(false)
const adminName = ref(storage.get('adminName') || '管理员')
const roleName = ref(storage.get('role') || '管理员')
const projectName = ref('社区文化娱乐管理系统')

const activeMenu = computed(() => route.path)

const userMenus = computed(() => {
  const menus = menu.list()
  const currentUserMenu = menus.find(m => m.roleName === roleName.value)
  return currentUserMenu ? currentUserMenu.backMenu : []
})

const handleCommand = (command) => {
  switch(command) {
    case 'center':
      router.push('/admin/center')
      break
    case 'updatePassword':
      router.push('/admin/update-password')
      break
    case 'logout':
      ElMessageBox.confirm('确定要退出登录吗?', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(() => {
        storage.clear()
        router.push('/admin/login')
      })
      break
  }
}

onMounted(() => {
  if (!storage.get('Token')) {
    router.push('/admin/login')
  }
})
</script>

<style scoped>
.app-wrapper {
  display: flex;
  height: 100vh;
}

.sidebar-container {
  width: 210px;
  background-color: #304156;
  transition: width 0.3s;
  overflow-y: auto;
}

.sidebar-collapsed .sidebar-container {
  width: 64px;
}

.logo-container {
  height: 60px;
  display: flex;
  align-items: center;
  justify-content: center;
  background-color: #2b3a4c;
}

.logo-container h3 {
  color: #fff;
  font-size: 16px;
  margin: 0;
  white-space: nowrap;
}

.main-container {
  flex: 1;
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

.navbar {
  height: 50px;
  background: #fff;
  box-shadow: 0 1px 4px rgba(0,21,41,.08);
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 20px;
}

.right-menu {
  display: flex;
  align-items: center;
}

.el-dropdown-link {
  cursor: pointer;
  color: #409EFF;
}

.app-main {
  flex: 1;
  overflow-y: auto;
  padding: 20px;
  background-color: #f0f2f5;
}
</style>
