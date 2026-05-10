<template>
  <div class="login-container" :style="{ backgroundImage: `url(${bgImage})` }">
    <div class="login-box" style="backgroundColor: rgba(225, 225, 225, 1)">
      <el-form class="login-form" label-position="left">
        <div class="title-container">
          <h3 class="title">社区文化娱乐管理系统登录</h3>
        </div>
        
        <el-form-item label="用户名" label-width="56px">
          <el-input 
            v-model="rulesForm.username" 
            placeholder="请输入用户名" 
            type="text"
          />
        </el-form-item>
        
        <el-form-item label="密码" label-width="56px">
          <el-input 
            v-model="rulesForm.password" 
            placeholder="请输入密码" 
            type="password"
            show-password
          />
        </el-form-item>
        
        <el-form-item v-if="showCode" label="验证码" label-width="56px">
          <el-input 
            v-model="rulesForm.code" 
            placeholder="请输入验证码" 
            type="text"
            style="width: 60%"
          />
          <div class="code-box" @click="getRandCode(4)">
            <span v-for="(item, index) in codes" :key="index" 
                  :style="{ color: item.color, transform: item.rotate, fontSize: item.size }">
              {{ item.num }}
            </span>
          </div>
        </el-form-item>
        
        <el-form-item label="角色" prop="role">
          <el-radio-group v-model="rulesForm.role">
            <el-radio 
              v-for="item in loginMenus" 
              :key="item.roleName"
              :label="item.roleName"
            >
              {{ item.roleName }}
            </el-radio>
          </el-radio-group>
        </el-form-item>
        
        <el-button 
          type="primary" 
          @click="handleLogin" 
          class="login-btn"
          style="background-color: rgba(244, 91, 75, 1); border-color: rgba(244, 91, 75, 1)"
        >
          登录
        </el-button>
      </el-form>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import menu from '@/utils/admin-menu'
import storage from '@/utils/admin-storage'
import http from '@/utils/admin-http'

const router = useRouter()

const bgImage = 'http://codegen.caihongy.cn/20201126/9eb5efe492f641c3adf7924941396247.jpg'
const showCode = true
const tableName = ref('')

const rulesForm = ref({
  username: '',
  password: '',
  role: '管理员',
  code: ''
})

const menus = ref([])
const loginMenus = ref([])
const codes = ref([
  { num: 1, color: '#000', rotate: '10deg', size: '16px' },
  { num: 2, color: '#000', rotate: '10deg', size: '16px' },
  { num: 3, color: '#000', rotate: '10deg', size: '16px' },
  { num: 4, color: '#000', rotate: '10deg', size: '16px' }
])

onMounted(() => {
  menus.value = menu.list()
  loginMenus.value = menus.value.filter(item => item.hasBackLogin === '是')
  rulesForm.value.role = '管理员'
  getRandCode(4)
})

const getRandCode = (len = 4) => {
  const chars = [
    'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k',
    'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v',
    'w', 'x', 'y', 'z', 'A', 'B', 'C', 'D', 'E', 'F', 'G',
    'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R',
    'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', '0', '1', '2',
    '3', '4', '5', '6', '7', '8', '9'
  ]
  const colors = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f']
  const sizes = ['14', '15', '16', '17', '18']

  for (let i = 0; i < len; i++) {
    let key = Math.floor(Math.random() * chars.length)
    codes.value[i].num = chars[key]
    
    let code = '#'
    for (let j = 0; j < 6; j++) {
      let key = Math.floor(Math.random() * colors.length)
      code += colors[key]
    }
    codes.value[i].color = code
    
    let rotate = Math.floor(Math.random() * 60)
    let plus = Math.floor(Math.random() * 2)
    if (plus === 1) rotate = '-' + rotate
    codes.value[i].rotate = 'rotate(' + rotate + 'deg)'
    
    let size = Math.floor(Math.random() * sizes.length)
    codes.value[i].size = sizes[size] + 'px'
  }
}

const handleLogin = async () => {
  let code = ''
  for (let i in codes.value) {
    code += codes.value[i].num
  }
  
  if (showCode && !rulesForm.value.code) {
    ElMessage.error('请输入验证码')
    return
  }
  
  if (showCode && rulesForm.value.code.toLowerCase() !== code.toLowerCase()) {
    ElMessage.error('验证码输入有误')
    getRandCode(4)
    return
  }
  
  if (!rulesForm.value.username) {
    ElMessage.error('请输入用户名')
    return
  }
  
  if (!rulesForm.value.password) {
    ElMessage.error('请输入密码')
    return
  }
  
  if (!rulesForm.value.role) {
    ElMessage.error('请选择角色')
    return
  }
  
  const currentMenu = menus.value.find(m => m.roleName === rulesForm.value.role)
  if (currentMenu) {
    tableName.value = currentMenu.tableName
  }
  
  try {
    const response = await http.post(
      `${tableName.value}/login?username=${rulesForm.value.username}&password=${rulesForm.value.password}`
    )
    
    if (response.data && response.data.code === 0) {
      storage.set('Token', response.data.token)
      storage.set('role', rulesForm.value.role)
      storage.set('sessionTable', tableName.value)
      storage.set('adminName', rulesForm.value.username)
      router.replace({ path: '/admin/home' })
    } else {
      ElMessage.error(response.data.msg || '登录失败')
    }
  } catch (error) {
    console.error('Login error:', error)
    ElMessage.error('登录失败,请检查网络连接')
  }
}
</script>

<style scoped>
.login-container {
  width: 100%;
  height: 100vh;
  background-size: cover;
  background-position: center;
  display: flex;
  align-items: center;
  justify-content: center;
}

.login-box {
  padding: 40px;
  border-radius: 10px;
  box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

.login-form {
  width: 400px;
}

.title-container {
  text-align: center;
  margin-bottom: 30px;
}

.title {
  color: rgba(244, 91, 75, 1);
  font-size: 24px;
  margin: 0;
}

.code-box {
  display: inline-block;
  margin-left: 10px;
  cursor: pointer;
  height: 40px;
  line-height: 40px;
  padding: 0 10px;
  background-color: #f5f5f5;
  border-radius: 4px;
}

.code-box span {
  margin: 0 2px;
  display: inline-block;
}

.login-btn {
  width: 100%;
  height: 40px;
  font-size: 17px;
  border-radius: 25px;
}

:deep(.el-input__inner) {
  background-color: rgba(202, 202, 202, 1);
  color: rgba(129, 129, 129, 1);
  height: 46px;
  line-height: 46px;
  border-radius: 25px;
}

:deep(.el-form-item__label) {
  color: rgba(136, 154, 164, 1);
  height: 46px;
  line-height: 46px;
}
</style>
