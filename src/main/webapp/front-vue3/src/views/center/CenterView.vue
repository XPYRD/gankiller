<template>
  <div class="center-container fade-in-up" v-loading="loading">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">个人中心</h2>
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item>个人中心</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="center-body">
      <el-card class="form-card" shadow="never">
        <template #header>
          <div class="card-header">
            <span>个人信息修改</span>
          </div>
        </template>
        
        <el-form ref="formRef" :model="form" :rules="rules" label-width="100px" class="profile-form">
          <template v-if="userTable === 'users'">
            <el-form-item label="用户名" prop="username">
              <el-input v-model="form.username" />
            </el-form-item>

            <el-form-item label="密码" prop="password">
              <el-input v-model="form.password" type="password" show-password />
            </el-form-item>

            <el-form-item label="角色" prop="role">
              <el-input v-model="form.role" readonly disabled />
            </el-form-item>

            <el-form-item label="注册时间" prop="addtime">
              <el-input v-model="form.addtime" readonly disabled />
            </el-form-item>
          </template>

          <template v-else>
            <!-- 兼容其他历史用户类型 -->
            <el-form-item label="用户名" prop="username">
              <el-input v-model="form.username" readonly disabled />
            </el-form-item>
            <el-form-item label="密码" prop="password">
              <el-input v-model="form.password" type="password" show-password />
            </el-form-item>
          </template>

          <el-form-item class="form-actions">
            <el-button type="primary" size="large" @click="handleSubmit">更新信息</el-button>
            <el-button size="large" @click="handleLogout" type="danger" plain>退出登录</el-button>
          </el-form-item>
        </el-form>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { get, postJson } from '../../utils/http'
import { clearAuth, getUserTable, getToken } from '../../utils/auth'

const router = useRouter()
const loading = ref(false)
const formRef = ref(null)

const userTable = getUserTable()

const form = reactive({})

// 校验规则
const rules = reactive({
  mima: [{ required: true, message: '密码不能为空', trigger: 'blur' }],
  lianxidianhua: [
    { pattern: /^[1][3,4,5,6,7,8,9][0-9]{9}$/, message: '请输入正确的手机号码', trigger: 'blur' }
  ],
  dianziyouxiang: [
    { type: 'email', message: '请输入正确的邮箱地址', trigger: ['blur', 'change'] }
  ]
})

const headers = computed(() => ({
  Token: getToken()
}))

const fetchProfile = async () => {
  if (!userTable) {
    ElMessage.warning('请先登录')
    router.push('/login')
    return
  }
  
  loading.value = true
  try {
    const res = await get(`${userTable}/session`)
    if (res && res.data) {
      Object.assign(form, res.data)
    }
  } catch (error) {
    console.error('获取个人信息失败', error)
  } finally {
    loading.value = false
  }
}

const handleSubmit = async () => {
  if (!formRef.value) return
  await formRef.value.validate(async (valid) => {
    if (valid) {
      try {
        const res = await postJson(`${userTable}/update`, form)
        if (res.code === 0) {
          ElMessage.success('更新成功')
          fetchProfile()
        }
      } catch (error) {
        console.error('更新失败:', error)
      }
    }
  })
}

const handleLogout = () => {
  clearAuth()
  ElMessage.success('已退出登录')
  router.push('/login')
}

onMounted(() => {
  fetchProfile()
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

.center-body {
  max-width: 800px;
  margin: 0 auto;
  padding: 0 20px 40px;
}

.form-card {
  border-radius: var(--radius-md);
}

.card-header span {
  font-size: 16px;
  font-weight: bold;
}

.profile-form {
  padding: 20px;
}

.avatar-uploader .el-upload {
  border: 1px dashed var(--border-color);
  border-radius: 6px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
  transition: var(--transition);
}

.avatar-uploader .el-upload:hover {
  border-color: var(--primary-color);
}

.avatar-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 150px;
  height: 150px;
  text-align: center;
  line-height: 150px;
  border: 1px dashed #dcdfe6;
  border-radius: 6px;
}

.avatar-uploader-icon:hover {
  border-color: var(--primary-color);
  color: var(--primary-color);
}

.avatar {
  width: 150px;
  height: 150px;
  display: block;
  object-fit: cover;
  border-radius: 6px;
  border: 1px solid var(--border-color);
}

.upload-tip {
  font-size: 12px;
  color: var(--text-muted);
  margin-top: 5px;
}

.form-actions {
  margin-top: 40px;
  padding-top: 20px;
  border-top: 1px dashed var(--border-color);
}
</style>
