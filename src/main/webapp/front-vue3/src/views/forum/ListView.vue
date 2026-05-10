<template>
  <div class="forum-container fade-in-up" v-loading="loading">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">社区论坛</h2>
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item>社区论坛</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="forum-body">
      <el-row :gutter="20">
        <!-- 左侧板块导航 -->
        <el-col :xs="24" :sm="6" :md="5">
          <el-card class="sidebar-card" shadow="never">
            <template #header>
              <div class="card-header">
                <span>论坛板块</span>
              </div>
            </template>
            <el-menu
              :default-active="activeBankuai"
              class="bankuai-menu"
              @select="handleBankuaiSelect"
            >
              <el-menu-item index="all">全部帖子</el-menu-item>
              <el-menu-item v-for="b in bankuaiList" :key="b.id" :index="b.id.toString()">
                {{ b.mingcheng }}
              </el-menu-item>
            </el-menu>
          </el-card>
        </el-col>

        <!-- 右侧帖子列表 -->
        <el-col :xs="24" :sm="18" :md="19">
          <el-card class="list-card" shadow="never">
            <template #header>
              <div class="list-header">
                <span class="title">帖子列表</span>
                <el-button type="primary" @click="goPublish">
                  <el-icon><Edit /></el-icon> 发布新帖
                </el-button>
              </div>
            </template>

            <div class="tiezi-list" v-if="tieziList.length > 0">
              <div class="tiezi-item" v-for="t in tieziList" :key="t.id">
                <div class="tiezi-main">
                  <h3 class="tiezi-title">{{ t.title }}</h3>
                  <div class="tiezi-meta">
                    <span class="author"><el-icon><User /></el-icon> {{ t.username || '匿名' }}</span>
                    <span class="time"><el-icon><Calendar /></el-icon> {{ t.addtime }}</span>
                    <el-tag size="small" type="info" v-if="t.bankuaiName">{{ t.bankuaiName }}</el-tag>
                  </div>
                </div>
                <div class="tiezi-action">
                   <el-button link type="primary" @click="viewDetail(t)">查看详情</el-button>
                </div>
              </div>
            </div>
            <el-empty v-else description="该板块下暂无帖子" />

            <div class="pagination-wrapper" v-if="total > 0">
              <el-pagination
                background
                layout="total, prev, pager, next"
                :total="total"
                :page-size="pageSize"
                :current-page="currentPage"
                @current-change="handleCurrentChange"
              />
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { Edit, User, Calendar } from '@element-plus/icons-vue'
import { get } from '../../utils/http'
import { useRouter } from 'vue-router'

const router = useRouter()
const loading = ref(false)
const bankuaiList = ref([])
const activeBankuai = ref('all')

const tieziList = ref([])
const total = ref(0)
const currentPage = ref(1)
const pageSize = ref(10)

const fetchBankuai = async () => {
  try {
    const res = await get('forumbankuai/list', { page: 1, limit: 100 })
    if (res && res.data) {
      bankuaiList.value = res.data.list
    }
  } catch (error) {
    console.error('获取板块列表失败', error)
  }
}

const fetchTiezi = async () => {
  loading.value = true
  try {
    const params = {
      page: currentPage.value,
      limit: pageSize.value,
      sort: 'addtime',
      order: 'desc'
    }
    if (activeBankuai.value !== 'all') {
      params.bankuai_id = activeBankuai.value
    }
    const res = await get('forumtiezi/list', params)
    if (res && res.data) {
      tieziList.value = res.data.list
    }
  } catch (error) {
    console.error('获取帖子失败', error)
  } finally {
    loading.value = false
  }
}

const handleBankuaiSelect = (index) => {
  activeBankuai.value = index
  currentPage.value = 1
  fetchTiezi()
}

const handleCurrentChange = (val) => {
  currentPage.value = val
  fetchTiezi()
}

const goPublish = () => {
  router.push('/forum/add')
}

const viewDetail = (item) => {
  router.push(`/forum/${item.id}`)
}

onMounted(() => {
  fetchBankuai()
  fetchTiezi()
})
</script>

<style scoped>
.page-header {
  background-color: #fff;
  padding: 20px 0;
  box-shadow: 0 2px 4px rgba(0,0,0,0.05);
  margin-bottom: 20px;
}

.header-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.page-title {
  margin: 0;
  font-size: 20px;
  color: var(--text-primary);
  border-left: 4px solid var(--primary-color);
  padding-left: 15px;
}

.forum-body {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px 40px;
}

.sidebar-card, .list-card {
  border-radius: var(--radius-md);
}

.card-header span {
  font-weight: bold;
  font-size: 16px;
}

.bankuai-menu {
  border-right: none;
}

.list-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.list-header .title {
  font-size: 16px;
  font-weight: bold;
}

.tiezi-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 0;
  border-bottom: 1px solid var(--border-color);
}

.tiezi-title {
  margin: 0 0 10px 0;
  font-size: 16px;
  color: var(--text-primary);
  cursor: pointer;
  transition: color 0.3s;
}

.tiezi-title:hover {
  color: var(--primary-color);
}

.tiezi-meta {
  display: flex;
  gap: 15px;
  align-items: center;
  color: var(--text-muted);
  font-size: 13px;
}

.pagination-wrapper {
  margin-top: 20px;
  text-align: center;
}
</style>
