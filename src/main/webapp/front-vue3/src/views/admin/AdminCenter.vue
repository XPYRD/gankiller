<template>
  <div class="center-container">
    <el-card>
      <template #header><span>个人信息</span></template>
      <el-form :model="userInfo" label-width="120px" style="max-width: 600px">
        <el-form-item label="用户名"><el-input v-model="userInfo.username" disabled /></el-form-item>
        <el-form-item label="姓名"><el-input v-model="userInfo.name" /></el-form-item>
        <el-form-item label="手机号"><el-input v-model="userInfo.phone" /></el-form-item>
        <el-form-item label="邮箱"><el-input v-model="userInfo.email" /></el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleUpdate">更新信息</el-button>
        </el-form-item>
      </el-form>
    </el-card>
  </div>
</template>
<script setup>
import { ref, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import storage from '@/utils/admin-storage'
import http from '@/utils/admin-http'

const userInfo = ref({ username: '', name: '', phone: '', email: '' })

onMounted(() => {
  const sessionTable = storage.get('sessionTable')
  if (sessionTable) {
    loadUserInfo()
  }
})

const loadUserInfo = async () => {
  try {
    const { data } = await http.get(`${storage.get('sessionTable')}/session`)
    if (data && data.code === 0) {
      userInfo.value = data.data
    }
  } catch { ElMessage.error('加载用户信息失败') }
}

const handleUpdate = async () => {
  try {
    const { data } = await http.post(`${storage.get('sessionTable')}/update`, userInfo.value)
    if (data && data.code === 0) ElMessage.success('更新成功')
    else ElMessage.error(data.msg || '更新失败')
  } catch { ElMessage.error('更新失败') }
}
</script>
<style scoped>.center-container{padding:20px}</style>
