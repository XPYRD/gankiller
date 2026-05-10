<template>
  <div class="vote-container fade-in-up" v-loading="loading">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">在线投票</h2>
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item>在线投票</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="vote-body">
      <el-card class="list-card" shadow="never">
        <template #header>
          <div class="card-header">
            <span>正在进行的投票活动 ({{ total }})</span>
          </div>
        </template>

        <div class="activity-list" v-if="dataList.length > 0">
          <div class="activity-item" v-for="item in dataList" :key="item.id">
            <div class="info">
              <h3 class="title">{{ item.biaoti }}</h3>
              <p class="desc">{{ item.guize }}</p>
              <div class="meta">
                <span>状态: <el-tag :type="item.zhuangtai === '启用' ? 'success' : 'info'" size="small">{{ item.zhuangtai }}</el-tag></span>
                <span>参与人数: <el-badge :value="item.canyurenshu" type="primary" /> </span>
                <span>结束时间: {{ item.jieshushijian }}</span>
              </div>
            </div>
            <div class="action">
              <el-button type="primary" @click="goDetail(item)">参与投票 / 查看结果</el-button>
            </div>
          </div>
        </div>
        <el-empty v-else description="当前暂无进行中的投票活动" />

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
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { get } from '../../utils/http'

const router = useRouter()
const loading = ref(false)
const dataList = ref([])
const total = ref(0)
const currentPage = ref(1)
const pageSize = ref(10)

const fetchList = async () => {
  loading.value = true
  try {
    const res = await get('toupiaohuodong/list', {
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
    console.error('获取投票列表失败', error)
  } finally {
    loading.value = false
  }
}

const handleCurrentChange = (val) => {
  currentPage.value = val
  fetchList()
}

const goDetail = (item) => {
  router.push(`/vote/${item.id}`)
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

.vote-body {
  max-width: 1000px;
  margin: 0 auto;
  padding: 0 20px 40px;
}

.card-header span {
  font-size: 16px;
  font-weight: bold;
}

.activity-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px 0;
  border-bottom: 1px dashed var(--border-color);
}

.title {
  margin: 0 0 10px 0;
  font-size: 18px;
  color: var(--text-primary);
}

.desc {
  margin: 0 0 15px 0;
  color: var(--text-secondary);
  font-size: 14px;
}

.meta {
  display: flex;
  gap: 20px;
  align-items: center;
  color: var(--text-muted);
  font-size: 13px;
}

.pagination-wrapper {
  margin-top: 20px;
  text-align: center;
}
</style>
