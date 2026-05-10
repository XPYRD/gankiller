<template>
  <div class="detail-container fade-in-up" v-loading="loading">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">{{ detail.huodongbiaoti || '活动详情' }}</h2>
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item :to="{ path: '/huodongxinxi' }">活动信息</el-breadcrumb-item>
          <el-breadcrumb-item>详情</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="detail-content" v-if="detail.id">
      <div class="top-section">
        <!-- 左侧轮播图 -->
        <div class="carousel-wrapper">
          <el-carousel trigger="click" height="400px" arrow="hover" v-if="swiperList.length">
            <el-carousel-item v-for="(img, index) in swiperList" :key="index">
              <img :src="img" class="carousel-img" />
            </el-carousel-item>
          </el-carousel>
          <div class="no-img" v-else>暂无图片</div>
        </div>

        <!-- 右侧信息 -->
        <div class="info-wrapper">
          <h1 class="info-title">{{ detail.huodongbiaoti }}</h1>
          
          <div class="info-list">
            <div class="info-item">
              <span class="label">发布时间：</span>
              <span class="value">{{ detail.fabushijian }}</span>
            </div>
            <div class="info-item">
              <span class="label">赞助企业：</span>
              <span class="value">{{ detail.zanzhuqiye }}</span>
            </div>
            <div class="info-item">
              <span class="label">活动开始时间：</span>
              <span class="value">{{ detail.huodongkaishishijian }}</span>
            </div>
            <div class="info-item">
              <span class="label">活动结束时间：</span>
              <span class="value">{{ detail.huodongjieshushijian }}</span>
            </div>
            <div class="info-item">
              <span class="label">负责人：</span>
              <span class="value">{{ detail.fuzeren }}</span>
            </div>
            <div class="info-item">
              <span class="label">活动场地：</span>
              <span class="value">{{ detail.huodongchangdi }}</span>
            </div>
            <div class="info-item" v-if="detail.price">
              <span class="label">价格：</span>
              <span class="value price-value">{{ detail.price }} RMB</span>
            </div>
          </div>

          <div class="action-buttons" v-if="isLoggedIn">
            <el-button type="primary" @click="handleCross('huodongcanyurenyuan')">生成名单</el-button>
            <el-button type="primary" @click="handleCross('huodongjingfei')">生成经费列表</el-button>
            <el-button type="success" @click="handleCross('huodongbaoming')">报 名</el-button>
          </div>
          <div class="login-tip" v-else>
            <el-alert title="请登录后进行报名或操作" type="warning" show-icon :closable="false" />
          </div>
        </div>
      </div>

      <!-- 底部 Tabs -->
      <div class="bottom-section">
        <el-tabs type="border-card">
          <el-tab-pane label="活动内容">
            <div class="rich-text-content" v-html="detail.huodongneirong"></div>
          </el-tab-pane>
        </el-tabs>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { get } from '../../utils/http'
import { isLoggedIn } from '../../utils/auth'

const route = useRoute()
const router = useRouter()

const loading = ref(false)
const detail = ref({})
const swiperList = ref([])

const fetchDetail = async () => {
  const id = route.params.id
  if (!id) return
  
  loading.value = true
  try {
    const res = await get(`huodongxinxi/detail/${id}`)
    if (res && res.data) {
      detail.value = res.data
      if (res.data.zhaopian) {
        swiperList.value = res.data.zhaopian.split(',').filter(item => item)
      }
    }
  } catch (error) {
    console.error('获取详情失败:', error)
  } finally {
    loading.value = false
  }
}

const handleCross = (table) => {
  // 保存跨表数据到 localStorage
  localStorage.setItem('crossTable', 'huodongxinxi')
  localStorage.setItem('crossObj', JSON.stringify(detail.value))
  
  // 对于大部分表可能是提示联系后台，但我们尽量模拟原生前端跳转
  if (table === 'huodongbaoming') {
    router.push({ path: '/huodongbaoming/add', query: { cross: true } })
  } else {
    // Other tables are not fully implemented in front-vue3 as per scope, so we mock them
    router.push({ path: `/${table}/add`, query: { cross: true } }).catch(() => {
        // If route doesn't exist yet, show message
        ElMessage.info(`${table} 的前端页面暂未在 Vue3 重写范围内`)
    })
  }
}

onMounted(() => {
  fetchDetail()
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

.detail-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px 40px;
}

.top-section {
  display: flex;
  background: var(--bg-card);
  border-radius: var(--radius-md);
  box-shadow: var(--shadow-sm);
  padding: 20px;
  margin-bottom: 30px;
}

.carousel-wrapper {
  width: 400px;
  flex-shrink: 0;
  border-radius: var(--radius-sm);
  overflow: hidden;
  box-shadow: 0 0 10px rgba(0,0,0,0.1);
}

.carousel-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.no-img {
  width: 100%;
  height: 400px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #f5f7fa;
  color: #909399;
}

.info-wrapper {
  flex: 1;
  padding-left: 40px;
}

.info-title {
  font-size: 22px;
  color: var(--text-primary);
  margin-bottom: 20px;
  padding-bottom: 15px;
  border-bottom: 1px solid var(--border-color);
}

.info-list {
  margin-bottom: 30px;
}

.info-item {
  display: flex;
  padding: 10px 0;
  border-bottom: 1px dashed var(--border-color);
}

.label {
  width: 120px;
  color: var(--text-secondary);
  font-weight: 500;
}

.value {
  flex: 1;
  color: var(--text-primary);
  word-break: break-all;
}

.price-value {
  color: #f56c6c;
  font-weight: bold;
  font-size: 18px;
}

.action-buttons {
  display: flex;
  gap: 15px;
  margin-top: 20px;
}

.bottom-section {
  background: var(--bg-card);
  border-radius: var(--radius-md);
  box-shadow: var(--shadow-sm);
}

.rich-text-content {
  padding: 20px;
  line-height: 1.8;
  color: var(--text-primary);
}

.rich-text-content :deep(img) {
  max-width: 100%;
  height: auto;
}
</style>
