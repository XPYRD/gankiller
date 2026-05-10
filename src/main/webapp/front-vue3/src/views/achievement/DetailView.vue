<template>
  <div class="detail-container fade-in-up" v-loading="loading">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">成果详情</h2>
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item :to="{ path: '/achievement' }">成果展示</el-breadcrumb-item>
          <el-breadcrumb-item>详情</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="detail-body">
      <div v-if="detail.id" class="detail-card">
        <!-- 头部：图片 + 基本信息 -->
        <div class="hero-section">
          <el-image
            v-if="cover"
            :src="cover"
            :preview-src-list="[cover]"
            preview-teleported
            class="hero-image"
            fit="cover"
          />
          <div class="hero-info">
            <span class="type-badge">{{ detail.leixing }}</span>
            <h1 class="detail-title">{{ detail.biaoti }}</h1>
            <div class="meta-row">
              <span class="meta-item">
                <el-icon><View /></el-icon> 浏览量 {{ detail.liulanliang || 0 }}
              </span>
              <span class="meta-item">
                <el-icon><Pointer /></el-icon> 点赞量 {{ detail.dianzanliang || 0 }}
              </span>
              <span class="meta-item" v-if="detail.zhiding === '是'">
                <el-icon><Star /></el-icon> 置顶推荐
              </span>
            </div>
          </div>
        </div>

        <!-- 简介 -->
        <div class="content-section">
          <h2 class="section-title">成果简介</h2>
          <div class="content-text">{{ detail.jianjie || '暂无简介' }}</div>
        </div>

        <!-- 视频 -->
        <div class="content-section" v-if="detail.shipin">
          <h2 class="section-title">展示视频</h2>
          <video class="video-player" controls preload="metadata">
            <source :src="resolveUploadUrl(detail.shipin)" />
            您的浏览器不支持视频播放
          </video>
        </div>

        <!-- 操作栏 -->
        <div class="action-bar">
          <el-button @click="goBack">
            <el-icon><ArrowLeft /></el-icon> 返回列表
          </el-button>
          <el-button type="primary" @click="handleLike">
            <el-icon><Pointer /></el-icon> 点赞 ({{ likeCount }})
          </el-button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { View, Pointer, Star, ArrowLeft } from '@element-plus/icons-vue'
import { get, postJson } from '../../utils/http'
import { resolveUploadUrl } from '../../utils/config'

const route = useRoute()
const router = useRouter()
const loading = ref(false)
const detail = ref({})
const likeCount = ref(0)

const cover = computed(() => {
  if (!detail.value.tupian) return ''
  return resolveUploadUrl(String(detail.value.tupian).split(',')[0])
})

const fetchDetail = async () => {
  loading.value = true
  try {
    const res = await get(`chengguozhanshi/detail/${route.params.id}`)
    if (res && res.data) {
      detail.value = res.data
      likeCount.value = res.data.dianzanliang || 0
    }
  } catch (error) {
    ElMessage.error('加载成果详情失败')
    console.error(error)
  } finally {
    loading.value = false
  }
}

const handleLike = async () => {
  try {
    const newCount = likeCount.value + 1
    const res = await postJson('chengguozhanshi/update', {
      id: detail.value.id,
      dianzanliang: newCount
    })
    if (res.code === 0) {
      likeCount.value = newCount
      detail.value.dianzanliang = newCount
      ElMessage.success('点赞成功')
    } else {
      ElMessage.error(res.msg || '点赞失败')
    }
  } catch (error) {
    ElMessage.error('点赞失败')
    console.error(error)
  }
}

const goBack = () => {
  router.push('/achievement')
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
  border-left: 4px solid var(--primary-color);
  padding-left: 15px;
}

.detail-body {
  max-width: 900px;
  margin: 0 auto;
  padding: 0 20px 60px;
}

.detail-card {
  background: #fff;
  border-radius: var(--radius-lg);
  overflow: hidden;
  box-shadow: var(--shadow-sm);
}

/* Hero Section */
.hero-section {
  position: relative;
}

.hero-image {
  width: 100%;
  height: 400px;
  display: block;
}

.hero-info {
  padding: 28px 32px;
  background: #fff;
}

.type-badge {
  display: inline-block;
  padding: 4px 14px;
  background: var(--primary-bg);
  color: var(--primary-color);
  border-radius: 20px;
  font-size: 13px;
  font-weight: 600;
  margin-bottom: 12px;
}

.detail-title {
  margin: 0 0 14px;
  font-size: 26px;
  font-weight: 700;
  color: var(--text-primary);
  line-height: 1.4;
}

.meta-row {
  display: flex;
  gap: 24px;
  align-items: center;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 5px;
  font-size: 14px;
  color: var(--text-muted);
}

.meta-item .el-icon {
  font-size: 16px;
}

/* Content Section */
.content-section {
  padding: 28px 32px;
  border-top: 1px solid var(--border-color);
}

.section-title {
  margin: 0 0 16px;
  font-size: 18px;
  font-weight: 600;
  color: var(--text-primary);
  position: relative;
  padding-left: 14px;
}

.section-title::before {
  content: '';
  position: absolute;
  left: 0;
  top: 50%;
  transform: translateY(-50%);
  width: 4px;
  height: 20px;
  background: var(--primary-color);
  border-radius: 2px;
}

.content-text {
  font-size: 15px;
  line-height: 1.8;
  color: var(--text-secondary);
  white-space: pre-wrap;
}

/* Video */
.video-player {
  width: 100%;
  max-height: 480px;
  border-radius: 8px;
  background: #000;
}

/* Action Bar */
.action-bar {
  display: flex;
  justify-content: center;
  gap: 16px;
  padding: 24px 32px;
  border-top: 1px solid var(--border-color);
}

@media (max-width: 768px) {
  .hero-image {
    height: 240px;
  }

  .hero-info {
    padding: 20px;
  }

  .detail-title {
    font-size: 20px;
  }

  .content-section {
    padding: 20px;
  }

  .meta-row {
    flex-wrap: wrap;
    gap: 12px;
  }
}
</style>
