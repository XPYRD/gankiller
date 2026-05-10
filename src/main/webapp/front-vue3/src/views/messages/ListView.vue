<template>
  <div class="messages-container fade-in-up">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">留言反馈</h2>
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item>留言反馈</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="messages-body">
      <!-- 留言发表区域 -->
      <el-card class="publish-card" shadow="never" v-loading="submitting">
        <template #header>
          <div class="card-header">
            <span>发表留言</span>
          </div>
        </template>
        
        <el-form :model="form" :rules="rules" ref="formRef" v-if="isLoggedIn">
          <el-form-item prop="content">
            <el-input
              v-model="form.content"
              type="textarea"
              :rows="4"
              placeholder="请写下您的留言或反馈意见..."
              maxlength="200"
              show-word-limit
            />
          </el-form-item>
          <el-form-item style="text-align: right; margin-bottom: 0;">
            <el-button type="primary" @click="handleSubmit">
              <el-icon><Position /></el-icon> 提交留言
            </el-button>
          </el-form-item>
        </el-form>
        <div class="not-login-tip" v-else>
          <el-alert title="请登录后发表留言" type="info" show-icon :closable="false" />
          <el-button type="primary" style="margin-top: 15px;" @click="$router.push('/login')">前往登录</el-button>
        </div>
      </el-card>

      <!-- 留言列表 -->
      <el-card class="list-card" shadow="never" v-loading="loading">
        <template #header>
          <div class="card-header">
            <span>留言列表 ({{ total }})</span>
          </div>
        </template>

        <div class="message-list" v-if="dataList.length > 0">
          <div class="message-item" v-for="item in dataList" :key="item.id">
            <div class="user-info">
              <el-avatar icon="el-icon-user-solid">{{ item.username?.charAt(0).toUpperCase() || 'U' }}</el-avatar>
              <div class="meta">
                <span class="username">{{ item.username || '匿名用户' }}</span>
                <span class="time">{{ item.addtime }}</span>
              </div>
            </div>
            
            <div class="content">{{ item.content }}</div>
            
            <div class="reply-box" v-if="item.reply">
              <div class="reply-header">管理员回复：</div>
              <div class="reply-content">{{ item.reply }}</div>
            </div>
          </div>
        </div>
        <el-empty v-else description="暂无留言，快来抢沙发吧~" />

        <!-- 分页 -->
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
import { ref, reactive, onMounted } from 'vue'
import { Position } from '@element-plus/icons-vue'
import { ElMessage } from 'element-plus'
import { get, postJson } from '../../utils/http'
import { isLoggedIn } from '../../utils/auth'

const loading = ref(false)
const submitting = ref(false)
const dataList = ref([])
const total = ref(0)
const currentPage = ref(1)
const pageSize = ref(10)

const formRef = ref(null)
const form = reactive({
  content: '',
  userid: localStorage.getItem('userid') || ''
})

const rules = reactive({
  content: [{ required: true, message: '留言内容不能为空', trigger: 'blur' }]
})

const fetchList = async () => {
  loading.value = true
  try {
    const res = await get('messages/list', {
      page: currentPage.value,
      limit: pageSize.value
    })
    if (res && res.data) {
      dataList.value = res.data.list
      total.value = res.data.total
    }
  } catch (error) {
    console.error('获取留言列表失败', error)
  } finally {
    loading.value = false
  }
}

const handleCurrentChange = (val) => {
  currentPage.value = val
  fetchList()
}

const handleSubmit = async () => {
  if (!formRef.value) return
  await formRef.value.validate(async (valid) => {
    if (valid) {
      submitting.value = true
      try {
        const username = localStorage.getItem('adminName')
        const params = {
          content: form.content,
          userid: form.userid,
          username: username
        }
        const res = await postJson('messages/add', params)
        if (res.code === 0) {
          ElMessage.success('留言成功')
          form.content = ''
          currentPage.value = 1
          fetchList()
        }
      } catch (error) {
        console.error('留言提交失败:', error)
      } finally {
        submitting.value = false
      }
    }
  })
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

.messages-body {
  max-width: 900px;
  margin: 0 auto;
  padding: 0 20px 40px;
}

.card-header span {
  font-size: 16px;
  font-weight: bold;
}

.publish-card {
  margin-bottom: 20px;
  border-radius: var(--radius-sm);
}

.not-login-tip {
  text-align: center;
  padding: 20px 0;
}

.list-card {
  border-radius: var(--radius-sm);
}

.message-item {
  padding: 20px 0;
  border-bottom: 1px solid var(--border-color);
}

.message-item:last-child {
  border-bottom: none;
}

.user-info {
  display: flex;
  align-items: center;
  margin-bottom: 10px;
}

.meta {
  margin-left: 12px;
  display: flex;
  flex-direction: column;
}

.username {
  font-weight: 500;
  color: var(--text-primary);
  font-size: 14px;
}

.time {
  color: var(--text-muted);
  font-size: 12px;
  margin-top: 2px;
}

.content {
  color: var(--text-secondary);
  line-height: 1.6;
  margin-left: 52px; /* avatar size + margin */
  word-break: break-all;
  white-space: pre-wrap;
}

.reply-box {
  margin-left: 52px;
  margin-top: 15px;
  background-color: #f7f9fa;
  padding: 12px 15px;
  border-radius: 6px;
  border-left: 3px solid var(--primary-color);
}

.reply-header {
  font-size: 13px;
  font-weight: bold;
  color: var(--text-primary);
  margin-bottom: 5px;
}

.reply-content {
  font-size: 13px;
  color: var(--text-secondary);
  line-height: 1.5;
  white-space: pre-wrap;
}

.pagination-wrapper {
  margin-top: 30px;
  display: flex;
  justify-content: center;
}
</style>
