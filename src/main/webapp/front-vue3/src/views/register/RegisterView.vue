<template>
  <div class="register-container">
    <div class="register-box">
      <div class="register-header">
        <h2>{{ projectName }}</h2>
        <p>创建新账号</p>
      </div>

      <el-form ref="formRef" :model="form" :rules="rules" size="large" class="register-form">
        <el-form-item prop="username">
          <el-input v-model="form.username" placeholder="请输入用户名" :prefix-icon="User" />
        </el-form-item>

        <el-form-item prop="password">
          <el-input v-model="form.password" type="password" placeholder="请输入密码" show-password :prefix-icon="Lock" />
        </el-form-item>

        <el-form-item prop="confirmPassword">
          <el-input v-model="form.confirmPassword" type="password" placeholder="请再次输入密码" show-password :prefix-icon="Lock" />
        </el-form-item>

        <el-form-item prop="captcha">
          <div class="captcha-wrapper">
            <el-input v-model="form.captcha" placeholder="请输入验证码" />
            <div class="captcha-img" @click="generateCaptcha">
              <span v-for="(char, index) in captchaChars" :key="index" :style="char.style">{{ char.char }}</span>
            </div>
          </div>
        </el-form-item>

        <el-form-item>
          <el-button type="primary" class="register-btn" :loading="loading" @click="handleRegister">
            注 册
          </el-button>
        </el-form-item>

        <div class="form-footer">
          <span>已有账号？</span>
          <el-link type="primary" :underline="false" @click="$router.push('/login')">返回登录</el-link>
        </div>
      </el-form>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { User, Lock } from '@element-plus/icons-vue'
import { ElMessage } from 'element-plus'
import { projectName } from '../../utils/config'
import { postJson } from '../../utils/http'

const router = useRouter()
const formRef = ref(null)
const loading = ref(false)

const form = reactive({
  username: '',
  password: '',
  confirmPassword: '',
  captcha: ''
})

const generatedCaptcha = ref('')
const captchaChars = ref([])

const validateConfirmPassword = (rule, value, callback) => {
  if (value !== form.password) {
    callback(new Error('两次输入的密码不一致'))
  } else {
    callback()
  }
}

const validateCaptcha = (rule, value, callback) => {
  if (value.toLowerCase() !== generatedCaptcha.value.toLowerCase()) {
    callback(new Error('验证码不正确'))
  } else {
    callback()
  }
}

const rules = reactive({
  username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' },
    { min: 6, message: '密码长度不能少于6位', trigger: 'blur' }
  ],
  confirmPassword: [
    { required: true, message: '请确认密码', trigger: 'blur' },
    { validator: validateConfirmPassword, trigger: 'blur' }
  ],
  captcha: [
    { required: true, message: '请输入验证码', trigger: 'blur' },
    { validator: validateCaptcha, trigger: 'blur' }
  ]
})

const generateCaptcha = () => {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
  let result = ''
  let displayChars = []

  for (let i = 0; i < 4; i++) {
    const char = chars.charAt(Math.floor(Math.random() * chars.length))
    result += char

    const color = '#' + Math.floor(Math.random() * 16777215).toString(16).padEnd(6, '0')
    const rotation = Math.floor(Math.random() * 60) - 30
    const fontSize = Math.floor(Math.random() * 8) + 16

    displayChars.push({
      char,
      style: {
        color,
        transform: `rotate(${rotation}deg)`,
        fontSize: `${fontSize}px`,
        display: 'inline-block',
        margin: '0 3px',
        fontWeight: 'bold'
      }
    })
  }

  generatedCaptcha.value = result
  captchaChars.value = displayChars
}

onMounted(() => {
  generateCaptcha()
})

const handleRegister = async () => {
  if (!formRef.value) return

  await formRef.value.validate(async (valid) => {
    if (!valid) return

    loading.value = true
    try {
      await postJson('xuesheng/register', {
        xuehao: form.username,
        mima: form.password
      })

      ElMessage.success('注册成功，请登录')
      router.push('/login')
    } catch (error) {
      generateCaptcha()
      form.captcha = ''
    } finally {
      loading.value = false
    }
  })
}
</script>

<style scoped>
.register-container {
  height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  background-image: url('http://codegen.caihongy.cn/20210115/b0a7bab150b643b9b436cb50eb34b1fd.jpg');
  background-size: cover;
  background-position: center;
}

.register-box {
  width: 420px;
  background: rgba(255, 255, 255, 0.95);
  padding: 40px;
  border-radius: var(--radius-md);
  box-shadow: var(--shadow-lg);
}

.register-header {
  text-align: center;
  margin-bottom: 30px;
}

.register-header h2 {
  font-size: 24px;
  color: var(--text-primary);
  margin-bottom: 8px;
}

.register-header p {
  color: var(--text-secondary);
  font-size: 14px;
}

.captcha-wrapper {
  display: flex;
  width: 100%;
}

.captcha-wrapper .el-input {
  flex: 1;
  margin-right: 15px;
}

.captcha-img {
  width: 100px;
  height: 40px;
  background: #f0f2f5;
  border-radius: 4px;
  display: flex;
  justify-content: center;
  align-items: center;
  cursor: pointer;
  user-select: none;
  letter-spacing: 2px;
}

.register-btn {
  width: 100%;
  font-size: 16px;
  margin-top: 10px;
}

.form-footer {
  text-align: center;
  margin-top: 15px;
}
</style>
