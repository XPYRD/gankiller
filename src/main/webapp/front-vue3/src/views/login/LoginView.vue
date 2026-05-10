<template>
  <div class="login-container">
    <div class="login-box">
      <div class="login-header">
        <h2>{{ projectName }}</h2>
        <p>欢迎登录系统</p>
      </div>

      <el-form ref="loginFormRef" :model="loginForm" :rules="rules" size="large" class="login-form">
        <el-form-item prop="username">
          <el-input v-model="loginForm.username" placeholder="请输入账号" :prefix-icon="User" />
        </el-form-item>
        
        <el-form-item prop="password">
          <el-input v-model="loginForm.password" type="password" placeholder="请输入密码" show-password :prefix-icon="Lock" />
        </el-form-item>

        <el-form-item prop="captcha">
          <div class="captcha-wrapper">
            <el-input v-model="loginForm.captcha" placeholder="请输入验证码" />
            <div class="captcha-img" @click="generateCaptcha">
              <span v-for="(char, index) in captchaChars" :key="index" :style="char.style">{{ char.char }}</span>
            </div>
          </div>
        </el-form-item>

        <el-form-item prop="role">
          <el-radio-group v-model="loginForm.role">
            <el-radio v-for="role in roles" :key="role.roleName" :label="role.roleName">
              {{ role.roleName }}
            </el-radio>
          </el-radio-group>
        </el-form-item>

        <el-form-item>
          <el-button type="primary" class="login-btn" :loading="loading" @click="handleLogin">
            登 录
          </el-button>
        </el-form-item>

        <div class="form-footer">
          <el-link type="primary" :underline="false" @click="$router.push('/register')">没账号？前往注册</el-link>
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
import { projectName, menu } from '../../utils/config'
import { get } from '../../utils/http'
import { getRole, getToken, saveAuth, saveUserId } from '../../utils/auth'

const router = useRouter()
const loginFormRef = ref(null)
const loading = ref(false)

const roles = menu.filter(m => m.hasFrontLogin === '是')

const loginForm = reactive({
  username: '',
  password: '',
  role: roles.find(r => r.roleName === '用户')?.roleName || roles[0]?.roleName || '',
  captcha: ''
})

const generatedCaptcha = ref('')
const captchaChars = ref([])

const validateCaptcha = (rule, value, callback) => {
  if (value.toLowerCase() !== generatedCaptcha.value.toLowerCase()) {
    callback(new Error('验证码不正确'))
  } else {
    callback()
  }
}

const rules = reactive({
  username: [{ required: true, message: '请输入账号', trigger: 'blur' }],
  password: [{ required: true, message: '请输入密码', trigger: 'blur' }],
  captcha: [
    { required: true, message: '请输入验证码', trigger: 'blur' },
    { validator: validateCaptcha, trigger: 'blur' }
  ],
  role: [{ required: true, message: '请选择角色', trigger: 'change' }]
})

// 生成随机验证码
const generateCaptcha = () => {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
  let result = ''
  let displayChars = []
  
  for (let i = 0; i < 4; i++) {
    const char = chars.charAt(Math.floor(Math.random() * chars.length))
    result += char
    
    // 随机样式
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

const handleLogin = async () => {
  if (!loginFormRef.value) return
  
  await loginFormRef.value.validate(async (valid) => {
    if (valid) {
      loading.value = true
      try {
        const selectedRole = roles.find(r => r.roleName === loginForm.role)
        // role name to display in localstorage
        const roleName = selectedRole ? selectedRole.roleName : ''
        
        const res = await get(`${selectedRole?.tableName || 'users'}/login`, {
          username: loginForm.username,
          password: loginForm.password
        })
        
        if (res && res.token) {
          const actualRole = res.role || ''
          if (actualRole && roleName && actualRole !== roleName) {
            ElMessage.error(`角色不匹配：该账号实际为“${actualRole}”，请使用对应角色登录`)
            generateCaptcha()
            loginForm.captcha = ''
            return
          }

          saveAuth({
            token: res.token,
            role: actualRole || roleName,
            userTable: selectedRole?.tableName || 'users',
            username: loginForm.username
          })
          
          // 获取用户信息并保存 userId
          try {
            const userInfo = await get(`${selectedRole?.tableName || 'users'}/session`)
            if (userInfo && userInfo.data && userInfo.data.id) {
              saveUserId(userInfo.data.id)
            }
          } catch (error) {
            console.error('获取用户信息失败', error)
          }
          
          ElMessage.success('登录成功')
          
          if ((actualRole || roleName) === '管理员') {
             router.push('/admin/home')
          } else {
             router.push('/home')
          }
        }
      } catch (error) {
        generateCaptcha()
        loginForm.captcha = ''
      } finally {
        loading.value = false
      }
    }
  })
}

</script>

<style scoped>
.login-container {
  height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  background-image: url('http://codegen.caihongy.cn/20210115/b0a7bab150b643b9b436cb50eb34b1fd.jpg');
  background-size: cover;
  background-position: center;
}

.login-box {
  width: 420px;
  background: rgba(255, 255, 255, 0.95);
  padding: 40px;
  border-radius: var(--radius-md);
  box-shadow: var(--shadow-lg);
}

.login-header {
  text-align: center;
  margin-bottom: 30px;
}

.login-header h2 {
  font-size: 24px;
  color: var(--text-primary);
  margin-bottom: 8px;
}

.login-header p {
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

.login-btn {
  width: 100%;
  font-size: 16px;
  margin-top: 10px;
}

.form-footer {
  text-align: right;
  margin-top: 15px;
}
</style>
