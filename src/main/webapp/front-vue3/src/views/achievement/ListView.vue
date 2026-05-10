<template>
  <div class="achievement-container fade-in-up" v-loading="loading">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">成果展示</h2>
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item>成果展示</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <!-- 瀑布流/网格展示大厅 -->
    <div class="gallery-container">
      <el-row :gutter="20" v-if="dataList.length > 0">
        <el-col :xs="24" :sm="12" :md="8" :lg="6" v-for="item in dataList" :key="item.id">
          <el-card class="achievement-card" shadow="hover" :body-style="{ padding: '0px' }" @click="goToDetail(item.id)">
            <div class="card-cover">
              <el-image 
                :src="item.tupian ? getCover(item.tupian) : 'https://picsum.photos/seed/achievement/400/300'" 
                class="cover-image"
                fit="cover"
              />
              <div class="type-tag">{{ item.leixing }}</div>
            </div>
            <div class="card-content">
              <h3 class="title text-ellipsis">{{ item.biaoti }}</h3>
              <p class="desc text-ellipsis-2">{{ item.jianjie }}</p>
              <div class="meta">
                <span class="stat"><el-icon><View /></el-icon> {{ item.liulanliang }}</span>
                <span class="stat"><el-icon><Pointer /></el-icon> {{ item.dianzanliang }}</span>
              </div>
            </div>
          </el-card>
        </el-col>
      </el-row>
      <el-empty v-else description="暂无成果展示" />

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
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { View, Pointer } from '@element-plus/icons-vue'
import { get } from '../../utils/http'
import { resolveUploadUrl } from '../../utils/config'

const router = useRouter()

const loading = ref(false)
const dataList = ref([])
const total = ref(0)
const currentPage = ref(1)
const pageSize = ref(12)

const fetchList = async () => {
  loading.value = true
  try {
    const res = await get('chengguozhanshi/list', {
      page: currentPage.value,
      limit: pageSize.value,
      sort: 'addtime',
      order: 'desc'
    })
    if (res && res.data) {
      dataList.value = res.data.list
      total.value = res.data.total
    }
  } catch (error) {
    console.error('获取成果列表失败', error)
  } finally {
    loading.value = false
  }
}

const getCover = (imgs) => {
  return resolveUploadUrl(imgs)
}

const handleCurrentChange = (val) => {
  currentPage.value = val
  fetchList()
}

const goToDetail = (id) => {
  router.push(`/achievement/${id}`)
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
  border-left: 4px solid var(--primary-color);
  padding-left: 15px;
}

.gallery-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px 40px;
}

.achievement-card {
  margin-bottom: 20px;
  border-radius: var(--radius-md);
  overflow: hidden;
  cursor: pointer;
  transition: all 0.3s;
}

.achievement-card:hover {
  transform: translateY(-5px);
}

.card-cover {
  position: relative;
  height: 180px;
  overflow: hidden;
}

.cover-image {
  width: 100%;
  height: 100%;
}

.type-tag {
  position: absolute;
  top: 10px;
  right: 10px;
  background-color: rgba(0, 0, 0, 0.6);
  color: #fff;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
}

.card-content {
  padding: 15px;
}

.title {
  margin: 0 0 10px 0;
  font-size: 16px;
  color: var(--text-primary);
}

.desc {
  margin: 0 0 15px 0;
  font-size: 13px;
  color: var(--text-secondary);
  line-height: 1.5;
  height: 38px; /* Approx 2 lines */
}

.meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
  color: var(--text-muted);
  font-size: 13px;
  border-top: 1px solid var(--border-color);
  padding-top: 10px;
}

.stat {
  display: flex;
  align-items: center;
  gap: 4px;
}

.stat .el-icon {
  font-size: 14px;
}

.text-ellipsis {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.text-ellipsis-2 {
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.pagination-wrapper {
  margin-top: 30px;
  text-align: center;
}
</style>
