<template>
  <div class="vote-detail-container fade-in-up" v-loading="loading">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">投票详情</h2>
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item :to="{ path: '/vote' }">在线投票</el-breadcrumb-item>
          <el-breadcrumb-item>投票详情</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="vote-detail-body">
      <el-card class="detail-card" shadow="never">
        <template #header>
          <div class="card-header">
            <span>{{ activityInfo.biaoti }}</span>
            <el-tag :type="activityInfo.zhuangtai === '启用' ? 'success' : 'info'" size="large">
              {{ activityInfo.zhuangtai }}
            </el-tag>
          </div>
        </template>

        <div class="activity-info">
          <p class="rule"><strong>投票规则：</strong>{{ activityInfo.guize }}</p>
          <div class="meta-info">
            <span>参与人数：{{ activityInfo.canyurenshu || 0 }}</span>
            <span>结束时间：{{ activityInfo.jieshushijian }}</span>
          </div>
        </div>

        <el-divider />

        <div class="options-section">
          <h3>投票选项</h3>
          <el-radio-group v-model="selectedOption" class="options-list" v-if="!hasVoted">
            <el-radio 
              v-for="option in options" 
              :key="option.id" 
              :label="option.id"
              class="option-item"
            >
              <div class="option-content">
                <span class="option-text">{{ option.biaoti }}</span>
              </div>
            </el-radio>
          </el-radio-group>

          <div v-else class="results-section">
            <div v-for="option in options" :key="option.id" class="result-item">
              <div class="result-header">
                <span class="option-name">{{ option.biaoti }}</span>
                <span class="vote-count">{{ option.piaoshu || 0 }} 票</span>
              </div>
              <el-progress 
                :percentage="calculatePercentage(option.piaoshu)" 
                :stroke-width="20"
                :color="progressColors"
              />
            </div>
          </div>
        </div>

        <div class="action-section" v-if="!hasVoted">
          <el-button 
            type="primary" 
            size="large" 
            :disabled="!selectedOption"
            @click="submitVote"
          >
            提交投票
          </el-button>
          <el-button size="large" @click="goBack">返回列表</el-button>
        </div>

        <div class="action-section" v-else>
          <el-button type="success" size="large" @click="goBack">
            投票成功，返回列表
          </el-button>
        </div>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { get, post } from '../../utils/http'

const route = useRoute()
const router = useRouter()

const loading = ref(false)
const activityInfo = ref({})
const options = ref([])
const selectedOption = ref(null)
const hasVoted = ref(false)
const totalVotes = ref(0)

const progressColors = [
  { color: '#f56c6c', percentage: 20 },
  { color: '#e6a23c', percentage: 40 },
  { color: '#5cb87a', percentage: 60 },
  { color: '#1989fa', percentage: 80 },
  { color: '#6f7ad3', percentage: 100 }
]

const calculatePercentage = (votes) => {
  if (totalVotes.value === 0) return 0
  return Math.round((votes / totalVotes.value) * 100)
}

const fetchDetail = async () => {
  loading.value = true
  try {
    const id = route.params.id
    const res = await get(`toupiaohuodong/detail/${id}`)
    if (res && res.data) {
      activityInfo.value = res.data
    }
  } catch (error) {
    console.error('获取投票详情失败', error)
    ElMessage.error('获取投票详情失败')
  } finally {
    loading.value = false
  }
}

const fetchOptions = async () => {
  try {
    const activityId = route.params.id
    console.log('请求投票选项，活动ID:', activityId)
    const res = await get('toupiaoxuanxiang/list', {
      huodong_id: activityId,
      page: 1,
      limit: 100
    })
    console.log('投票选项响应:', res)
    if (res && res.data && res.data.list) {
      options.value = res.data.list
      totalVotes.value = res.data.list.reduce((sum, opt) => sum + (opt.piaoshu || 0), 0)
      console.log('解析后的选项:', options.value, '总票数:', totalVotes.value)
    }
  } catch (error) {
    console.error('获取投票选项失败', error)
  }
}

const checkIfVoted = async () => {
  try {
    const userId = localStorage.getItem('userid')
    console.log('当前用户ID:', userId)
    if (!userId) {
      hasVoted.value = false
      return
    }
    
    const activityId = route.params.id
    console.log('检查投票状态，活动ID:', activityId, '用户ID:', userId)
    const res = await get('toupiaojilu/list', {
      huodong_id: activityId,
      yonghu_id: userId,
      page: 1,
      limit: 1
    })
    console.log('投票记录响应:', res)
    
    if (res && res.data && res.data.list && res.data.list.length > 0) {
      hasVoted.value = true
    } else {
      hasVoted.value = false
    }
  } catch (error) {
    console.error('检查投票状态失败', error)
    hasVoted.value = false
  }
}

const submitVote = async () => {
  if (!selectedOption.value) {
    ElMessage.warning('请选择一个投票选项')
    return
  }

  const userId = localStorage.getItem('userid')
  console.log('提交投票，用户ID:', userId)
  if (!userId) {
    ElMessage.warning('请先登录后再投票')
    router.push('/login')
    return
  }

  try {
    // 1. 保存投票记录
    const jiluData = {
      huodong_id: route.params.id,
      yonghu_id: userId,
      xuanxiang_id: selectedOption.value,
      toupiaoshijian: new Date().toLocaleString()
    }
    
    console.log('提交投票记录:', jiluData)
    const jiluRes = await post('toupiaojilu/add', jiluData)
    console.log('投票记录响应:', jiluRes)
    if (!jiluRes || jiluRes.code !== 0) {
      throw new Error('保存投票记录失败')
    }

    // 2. 更新选项票数
    const selectedOpt = options.value.find(opt => opt.id === selectedOption.value)
    if (selectedOpt) {
      selectedOpt.piaoshu = (selectedOpt.piaoshu || 0) + 1
      await post('toupiaoxuanxiang/update', selectedOpt)
    }

    // 3. 更新活动参与人数
    activityInfo.value.canyurenshu = (activityInfo.value.canyurenshu || 0) + 1
    await post('toupiaohuodong/update', activityInfo.value)

    // 4. 更新本地数据
    totalVotes.value++
    hasVoted.value = true
    
    ElMessage.success('投票成功！')
  } catch (error) {
    console.error('投票失败', error)
    ElMessage.error('投票失败，请重试')
  }
}

const goBack = () => {
  router.push('/vote')
}

onMounted(() => {
  fetchDetail()
  fetchOptions()
  checkIfVoted()
})
</script>

<style scoped>
.vote-detail-container {
  min-height: 100vh;
  background-color: #f5f7fa;
}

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

.vote-detail-body {
  max-width: 900px;
  margin: 0 auto;
  padding: 0 20px 40px;
}

.detail-card {
  border-radius: 8px;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.card-header span:first-child {
  font-size: 18px;
  font-weight: bold;
}

.activity-info {
  padding: 20px 0;
}

.rule {
  margin: 0 0 15px 0;
  color: var(--text-secondary);
  line-height: 1.6;
}

.meta-info {
  display: flex;
  gap: 30px;
  color: var(--text-muted);
  font-size: 14px;
}

.options-section {
  margin-top: 20px;
}

.options-section h3 {
  margin: 0 0 20px 0;
  font-size: 16px;
  color: var(--text-primary);
}

.options-list {
  display: flex;
  flex-direction: column;
  gap: 15px;
  width: 100%;
  max-width: 600px;
  margin: 0 auto;
}

.option-item {
  padding: 15px 20px;
  border: 2px solid var(--border-color);
  border-radius: 8px;
  transition: all 0.3s;
  min-height: 60px;
  height: 60px;
  display: flex;
  align-items: center;
  box-sizing: border-box;
  width: 100%;
  margin: 0;
}

.option-item:hover {
  border-color: var(--primary-color);
  background-color: #f0f9ff;
}

:deep(.option-item.is-checked) {
  border-color: var(--primary-color);
  background-color: #ecf5ff;
}

:deep(.option-item) {
  width: 100% !important;
  margin: 0 !important;
}

:deep(.option-item .el-radio__input) {
  display: flex;
  align-items: center;
  height: 100%;
}

:deep(.option-item .el-radio__label) {
  width: 100%;
  padding-left: 8px;
  display: flex;
  align-items: center;
  height: 100%;
}

.option-content {
  display: flex;
  align-items: center;
  width: 100%;
  height: 100%;
}

.option-text {
  font-size: 15px;
  color: var(--text-primary);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  flex: 1;
}

.results-section {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.result-item {
  padding: 15px;
  background-color: #f9f9f9;
  border-radius: 8px;
  min-height: 80px;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.result-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.option-name {
  font-size: 15px;
  font-weight: 500;
  color: var(--text-primary);
}

.vote-count {
  font-size: 14px;
  color: var(--primary-color);
  font-weight: bold;
}

.action-section {
  margin-top: 30px;
  text-align: center;
  padding-top: 20px;
  border-top: 1px solid var(--border-color);
}

.action-section .el-button {
  margin: 0 10px;
  min-width: 150px;
}
</style>
