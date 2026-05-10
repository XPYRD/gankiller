<template>
  <div class="list-container fade-in-up">
    <!-- 面包屑和标题区域 -->
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">活动信息</h2>
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item>活动信息</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="list-body">
      <!-- 搜索区域 -->
      <el-card class="search-card" shadow="never">
        <el-form :inline="true" :model="searchForm" class="search-form">
          <el-form-item label="活动标题">
            <el-input v-model="searchForm.huodongbiaoti" placeholder="请输入活动标题" clearable />
          </el-form-item>
          <el-form-item>
            <el-button type="primary" @click="handleSearch">
              <el-icon><Search /></el-icon> 搜索
            </el-button>
            <el-button v-if="isLoggedIn" type="success" @click="$router.push('/huodongxinxi/add')" disabled>
              <el-icon><Plus /></el-icon> 新增 (暂缓)
            </el-button>
          </el-form-item>
        </el-form>
      </el-card>

      <!-- 列表区域 -->
      <div class="activity-grid" v-loading="loading">
        <el-row :gutter="20" v-if="dataList.length > 0">
          <el-col :span="6" v-for="item in dataList" :key="item.id" class="grid-col">
            <el-card class="activity-card" shadow="hover" @click="goToDetail(item.id)">
              <div class="img-wrapper">
                <img :src="getCover(item.zhaopian)" class="cover-img" />
              </div>
              <div class="card-info">
                <div class="price" v-if="item.price">{{ item.price }} RMB</div>
                <h3 class="name" :title="item.huodongbiaoti">{{ item.huodongbiaoti }}</h3>
              </div>
            </el-card>
          </el-col>
        </el-row>
        <el-empty v-else description="暂无活动数据" />
      </div>

      <!-- 分页区域 -->
      <div class="pagination-wrapper" v-if="total > 0">
        <el-pagination
          background
          layout="total, prev, pager, next, jumper"
          :total="total"
          :page-size="pageSize"
          :current-page="currentPage"
          @current-change="handleCurrentChange"
        />
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { Search, Plus } from '@element-plus/icons-vue'
import { get } from '../../utils/http'
import { isLoggedIn } from '../../utils/auth'
import { resolveUploadUrl } from '../../utils/config'

const router = useRouter()

const loading = ref(false)
const dataList = ref([])
const total = ref(0)
const currentPage = ref(1)
const pageSize = ref(8)

const searchForm = reactive({
  huodongbiaoti: ''
})

const normalizePageData = (payload) => {
  if (!payload) {
    return { list: [], total: 0 }
  }
  if (Array.isArray(payload)) {
    return { list: payload, total: payload.length }
  }
  if (Array.isArray(payload.list)) {
    return { list: payload.list, total: Number(payload.total || payload.list.length || 0) }
  }
  if (Array.isArray(payload.records)) {
    return { list: payload.records, total: Number(payload.total || payload.records.length || 0) }
  }
  return { list: [], total: 0 }
}

const fetchList = async () => {
  loading.value = true
  try {
    const params = {
      page: currentPage.value,
      limit: pageSize.value
    }
    
    if (searchForm.huodongbiaoti) {
      params.huodongbiaoti = `%${searchForm.huodongbiaoti}%`
    }
    
    const res = await get('huodongxinxi/list', params)
    if (res && res.data) {
      const pageData = normalizePageData(res.data)
      dataList.value = pageData.list
      total.value = pageData.total
    }
  } catch (error) {
    console.error('获取活动列表失败:', error)
  } finally {
    loading.value = false
  }
}

const handleSearch = () => {
  currentPage.value = 1
  fetchList()
}

const handleCurrentChange = (val) => {
  currentPage.value = val
  fetchList()
}

const goToDetail = (id) => {
  router.push(`/huodongxinxi/${id}`)
}

const getCover = (imgs) => {
  return resolveUploadUrl(imgs)
}

onMounted(() => {
  fetchList()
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
  position: relative;
  padding-left: 15px;
}

.page-title::before {
  content: '';
  position: absolute;
  left: 0;
  top: 50%;
  transform: translateY(-50%);
  width: 4px;
  height: 20px;
  background-color: var(--primary-color);
  border-radius: 2px;
}

.list-body {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px 40px;
}

.search-card {
  margin-bottom: 20px;
  border-radius: var(--radius-sm);
}

.search-form {
  display: flex;
  align-items: center;
}

.activity-grid {
  min-height: 400px;
}

.grid-col {
  margin-bottom: 20px;
}

.activity-card {
  cursor: pointer;
  border-radius: var(--radius-md);
  overflow: hidden;
  border: none;
  background-color: #f7f7f7;
  transition: var(--transition);
}

.activity-card:hover {
  transform: translateY(-5px);
  box-shadow: var(--shadow-md);
}

:deep(.el-card__body) {
  padding: 0;
}

.img-wrapper {
  height: 220px;
  overflow: hidden;
}

.cover-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.5s ease;
}

.activity-card:hover .cover-img {
  transform: scale(1.05);
}

.card-info {
  padding: 15px;
  text-align: center;
  background-color: #fff;
}

.price {
  color: #b85d0b;
  font-size: 16px;
  font-weight: bold;
  margin-bottom: 5px;
}

.name {
  color: var(--text-primary);
  font-size: 16px;
  margin: 0;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.pagination-wrapper {
  margin-top: 30px;
  display: flex;
  justify-content: center;
}
</style>
