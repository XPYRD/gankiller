<template>
  <div class="password-container">
    <el-card>
      <template #header><span>修改密码</span></template>
      <el-form :model="form" :rules="rules" ref="formRef" label-width="120px" style="max-width: 500px">
        <el-form-item label="原密码" prop="oldPassword"><el-input v-model="form.oldPassword" type="password" show-password /></el-form-item>
        <el-form-item label="新密码" prop="newPassword"><el-input v-model="form.newPassword" type="password" show-password /></el-form-item>
        <el-form-item label="确认密码" prop="confirmPassword"><el-input v-model="form.confirmPassword" type="password" show-password /></el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleSubmit">提交</el-button>
          <el-button @click="handleReset">重置</el-button>
        </el-form-item>
      </el-form>
    </el-card>
  </div>
</template>
<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import storage from '@/utils/admin-storage'
import http from '@/utils/admin-http'

const router = useRouter()
const formRef = ref(null)
const form = reactive({ oldPassword: '', newPassword: '', confirmPassword: '' })

const validateConfirm = (rule, value, callback) => {
  if (value !== form.newPassword) callback(new Error('两次输入密码不一致'))
  else callback()
}

const rules = {
  oldPassword: [{ required: true, message: '请输入原密码', trigger: 'blur' }],
  newPassword: [{ required: true, message: '请输入新密码', trigger: 'blur' }, { min: 6, message: '密码长度至少6位', trigger: 'blur' }],
  confirmPassword: [{ required: true, message: '请确认密码', trigger: 'blur' }, { validator: validateConfirm, trigger: 'blur' }]
}

const handleSubmit = async () => {
  if (!formRef.value) return
  await formRef.value.validate(async (valid) => {
    if (valid) {
      try {
        const { data } = await http.post(`${storage.get('sessionTable')}/update`, {
          id: storage.get('userId'),
          password: form.newPassword
        })
        if (data && data.code === 0) {
          ElMessage.success('密码修改成功,请重新登录')
          storage.clear()
          router.push('/admin/login')
        } else ElMessage.error(data.msg || '修改失败')
      } catch { ElMessage.error('修改失败') }
    }
  })
}

const handleReset = () => { formRef.value?.resetFields() }
</script>
<style scoped>.password-container{padding:20px}</style>
