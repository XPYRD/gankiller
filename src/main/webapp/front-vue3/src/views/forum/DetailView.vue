<template>
  <div class="forum-detail-container fade-in-up" v-loading="loading">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">帖子详情</h2>
        <el-button @click="router.back()">返回列表</el-button>
      </div>
    </div>

    <div class="detail-body" v-if="tiezi.id">
      <el-card class="post-card" shadow="never">
        <h1 class="post-title">{{ tiezi.title }}</h1>
        <div class="post-meta">
          <span><el-icon><User /></el-icon> {{ tiezi.username }}</span>
          <span><el-icon><Calendar /></el-icon> {{ tiezi.addtime }}</span>
        </div>
        <el-divider />
        <div class="post-content" v-html="tiezi.content"></div>
      </el-card>

      <!-- 回帖评论区 -->
      <div class="comment-section">
        <h3>全部回复 ({{ total }})</h3>
        <el-card class="comment-input-card" shadow="never">
          <el-input
            v-model="newComment"
            type="textarea"
            :rows="3"
            placeholder="发表您的观点..."
          />
          <div class="input-action">
            <el-button type="primary" :disabled="!newComment" @click="submitComment">发表回复</el-button>
          </div>
        </el-card>

        <div class="comment-list" v-if="comments.length > 0">
          <div class="comment-item" v-for="c in comments" :key="c.id">
            <div class="comment-user">
               <el-avatar :size="40">{{ c.username?.charAt(0) || '匿' }}</el-avatar>
               <div class="u-info">
                 <span class="u-name">{{ c.username }}</span>
                 <span class="u-time">{{ c.addtime }}</span>
               </div>
            </div>
            <div class="comment-content">{{ c.content }}</div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { User, Calendar } from '@element-plus/icons-vue'
import { get, post } from '../../utils/http'
import { ElMessage } from 'element-plus'

const route = useRoute()
const router = useRouter()
const loading = ref(false)
const tiezi = ref({})
const comments = ref([])
const total = ref(0)
const newComment = ref('')

const fetchDetail = async () => {
  loading.value = true
  try {
    const res = await get(`forumtiezi/info/${route.params.id}`)
    if (res && res.code === 0) {
      tiezi.value = res.data
      fetchComments()
    }
  } catch (err) {
    console.error(err)
  } finally {
    loading.value = false
  }
}

const fetchComments = async () => {
  try {
    const res = await get('forumtiezi/list', {
      parentid: route.params.id,
      page: 1, limit: 100, sort: 'addtime', order: 'asc'
    })
    if (res && res.code === 0) {
      comments.value = res.data.list
      total.value = res.data.total
    }
  } catch (err) { console.error(err) }
}

const submitComment = async () => {
  if (!localStorage.getItem('Token')) {
    ElMessage.warning('请先登录后回复')
    return
  }
  try {
    const userId = localStorage.getItem('userid')
    const username = localStorage.getItem('adminName') || '用户'
    
    console.log('提交回复，用户ID:', userId, '用户名:', username)
    
    const res = await post('forumtiezi/save', {
      title: 'RE: ' + tiezi.value.title,
      content: newComment.value,
      parentid: tiezi.value.id,
      bankuai_id: tiezi.value.bankuai_id,
      userid: userId,
      username: username,
      isdone: '开放'
    })
    console.log('回复响应:', res)
    if (res && res.code === 0) {
      ElMessage.success('回复成功')
      newComment.value = ''
      fetchComments()
    } else {
      ElMessage.error(res.msg || '回复失败')
    }
  } catch (err) { 
    console.error('回复失败详情:', err)
    ElMessage.error('发送请求失败: ' + (err.message || '未知错误'))
  }
}

onMounted(() => {
  fetchDetail()
})
</script>

<style scoped>
.detail-body { max-width: 900px; margin: 0 auto; padding: 20px; }
.post-title { font-size: 24px; margin-bottom: 15px; }
.post-meta { display: flex; gap: 20px; color: #999; font-size: 14px; }
.post-content { line-height: 1.8; font-size: 16px; color: #333; }
.comment-section { margin-top: 40px; }
.comment-input-card { margin-bottom: 30px; }
.input-action { text-align: right; margin-top: 10px; }
.comment-item { padding: 15px 0; border-bottom: 1px solid #eee; }
.comment-user { display: flex; align-items: center; gap: 10px; margin-bottom: 10px; }
.u-info { display: flex; flex-direction: column; }
.u-name { font-weight: bold; font-size: 14px; }
.u-time { color: #999; font-size: 12px; }
.comment-content { padding-left: 50px; color: #444; }
</style>
