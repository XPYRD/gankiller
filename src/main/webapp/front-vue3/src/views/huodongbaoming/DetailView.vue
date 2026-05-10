<template>
  <div class="detail-container fade-in-up" v-loading="loading">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">报名详情</h2>
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item :to="{ path: '/huodongbaoming' }">报名记录</el-breadcrumb-item>
          <el-breadcrumb-item>详情</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="detail-body">
      <el-card shadow="never" class="detail-card">
        <el-descriptions :column="2" border>
          <el-descriptions-item label="活动标题">{{ detail.huodongbiaoti || '-' }}</el-descriptions-item>
          <el-descriptions-item label="赞助企业">{{ detail.zanzhuqiye || '-' }}</el-descriptions-item>
          <el-descriptions-item label="活动开始时间">{{ detail.huodongkaishishijian || '-' }}</el-descriptions-item>
          <el-descriptions-item label="活动结束时间">{{ detail.huodongjieshushijian || '-' }}</el-descriptions-item>
          <el-descriptions-item label="负责人">{{ detail.fuzeren || '-' }}</el-descriptions-item>
          <el-descriptions-item label="活动场地">{{ detail.huodongchangdi || '-' }}</el-descriptions-item>
          <el-descriptions-item label="姓名">{{ detail.xingming || '-' }}</el-descriptions-item>
          <el-descriptions-item label="报名时间">{{ detail.baomingshijian || '-' }}</el-descriptions-item>
          <el-descriptions-item label="审核状态">
            <el-tag :type="detail.sfsh === '是' ? 'success' : (detail.sfsh === '否' ? 'danger' : 'info')">
              {{ detail.sfsh || '待审核' }}
            </el-tag>
          </el-descriptions-item>
          <el-descriptions-item label="审核回复" :span="2">{{ detail.shhf || '-' }}</el-descriptions-item>
          <el-descriptions-item label="活动照片" :span="2">
            <el-image
              v-if="cover"
              style="width: 120px; height: 120px"
              :src="cover"
              :preview-src-list="[cover]"
              preview-teleported
              fit="cover"
            />
            <span v-else>-</span>
          </el-descriptions-item>
        </el-descriptions>

        <div class="actions">
          <el-button @click="goBack">返回</el-button>
        </div>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { computed, onMounted, reactive, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { get } from '../../utils/http'
import { resolveUploadUrl } from '../../utils/config'

const route = useRoute()
const router = useRouter()
const loading = ref(false)
const detail = reactive({})

const cover = computed(() => {
  if (!detail.zhaopian) return ''
  return resolveUploadUrl(String(detail.zhaopian).split(',')[0])
})

const fetchDetail = async () => {
  loading.value = true
  try {
    const res = await get(`huodongbaoming/detail/${route.params.id}`)
    if (res && res.data) {
      Object.assign(detail, res.data)
    }
  } catch (error) {
    ElMessage.error('加载报名详情失败')
  } finally {
    loading.value = false
  }
}

const goBack = () => {
  router.push('/huodongbaoming')
}

onMounted(() => {
  fetchDetail()
})
</script>

<style scoped>
.page-header {
  background-color: #fff;
  padding: 20px 0;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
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

.detail-body {
  max-width: 1000px;
  margin: 0 auto;
  padding: 0 20px 40px;
}

.detail-card {
  border-radius: var(--radius-sm);
}

.actions {
  margin-top: 20px;
  text-align: right;
}
</style>
