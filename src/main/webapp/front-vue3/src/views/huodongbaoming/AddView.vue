<template>
  <div class="add-container fade-in-up" v-loading="loading">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">活动报名</h2>
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item :to="{ path: '/huodongbaoming' }">活动报名列表</el-breadcrumb-item>
          <el-breadcrumb-item>提交报名</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="add-content">
      <el-card class="form-card" shadow="never">
        <el-form ref="formRef" :model="form" :rules="rules" label-width="120px">
          
          <el-form-item label="活动标题" prop="huodongbiaoti">
            <el-input v-model="form.huodongbiaoti" :readonly="Boolean(crossRole.huodongbiaoti)" />
          </el-form-item>
          
          <el-form-item label="赞助企业" prop="zanzhuqiye">
            <el-input v-model="form.zanzhuqiye" :readonly="Boolean(crossRole.zanzhuqiye)" />
          </el-form-item>

          <el-form-item label="活动开始时间" prop="huodongkaishishijian">
            <el-input v-model="form.huodongkaishishijian" :readonly="Boolean(crossRole.huodongkaishishijian)" />
          </el-form-item>

          <el-form-item label="活动结束时间" prop="huodongjieshushijian">
            <el-input v-model="form.huodongjieshushijian" :readonly="Boolean(crossRole.huodongjieshushijian)" />
          </el-form-item>

          <el-form-item label="负责人" prop="fuzeren">
            <el-input v-model="form.fuzeren" :readonly="Boolean(crossRole.fuzeren)" />
          </el-form-item>

          <el-form-item label="活动场地" prop="huodongchangdi">
            <el-input v-model="form.huodongchangdi" :readonly="Boolean(crossRole.huodongchangdi)" />
          </el-form-item>

          <el-form-item label="活动照片" prop="zhaopian">
            <div class="img-preview" v-if="form.zhaopian">
              <img :src="getCover(form.zhaopian)" class="preview-img" />
            </div>
            <!-- 由于跨表场景下照片是从原表带过来的，前台暂不实现照片的二次上传覆盖 -->
          </el-form-item>

          <el-form-item label="姓名" prop="xingming">
            <el-input v-model="form.xingming" :readonly="Boolean(crossRole.xingming)" />
          </el-form-item>

          <el-form-item label="报名时间" prop="baomingshijian">
            <el-date-picker
              v-model="form.baomingshijian"
              type="date"
              placeholder="选择报名时间"
              value-format="YYYY-MM-DD"
              style="width: 100%"
            />
          </el-form-item>

          <el-form-item class="form-actions">
            <el-button type="primary" size="large" @click="handleSubmit">确 定</el-button>
            <el-button size="large" @click="goBack">返 回</el-button>
          </el-form-item>
        </el-form>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { get, postJson } from '../../utils/http'
import { ElMessage } from 'element-plus'
import { getUserTable } from '../../utils/auth'

const router = useRouter()
const route = useRoute()

const formRef = ref(null)
const loading = ref(false)

const form = reactive({
  huodongbiaoti: '',
  zanzhuqiye: '',
  huodongkaishishijian: '',
  huodongjieshushijian: '',
  fuzeren: '',
  huodongchangdi: '',
  zhaopian: '',
  xingming: '',
  baomingshijian: '',
  userid: localStorage.getItem('userid') || ''
})

// 记录哪些字段是通过跨表带过来的，设置为只读
const crossRole = reactive({})

const rules = reactive({
  huodongbiaoti: [{ required: true, message: '请输入活动标题', trigger: 'blur' }],
  xingming: [{ required: true, message: '请输入姓名', trigger: 'blur' }],
  baomingshijian: [{ required: true, message: '请选择报名时间', trigger: 'change' }]
})

const initData = async () => {
  loading.value = true
  try {
    // 1. 如果是从详情页点过来，获取跨表数据
    if (route.query.cross) {
      const crossObjStr = localStorage.getItem('crossObj')
      if (crossObjStr) {
        const crossObj = JSON.parse(crossObjStr)
        for (const key in form) {
          if (crossObj[key] !== undefined && key !== 'userid') {
            form[key] = crossObj[key]
            crossRole[key] = true
          }
        }
      }
    }

    // 2. 获取当前登录用户信息（比如姓名）
    const table = getUserTable()
    if (table) {
      const res = await get(`${table}/session`)
      if (res && res.data) {
        if (res.data.xingming && !form.xingming) {
          form.xingming = res.data.xingming
          crossRole.xingming = true
        }
      }
    }

    // 3. 初始报名时间设为今天
    if (!form.baomingshijian) {
      const d = new Date()
      const year = d.getFullYear()
      const month = String(d.getMonth() + 1).padStart(2, '0')
      const date = String(d.getDate()).padStart(2, '0')
      form.baomingshijian = `${year}-${month}-${date}`
    }
  } catch (error) {
    console.error('初始化数据失败', error)
  } finally {
    loading.value = false
  }
}

const getCover = (imgs) => {
  if (!imgs) return ''
  return imgs.split(',')[0]
}

const handleSubmit = async () => {
  if (!formRef.value) return
  await formRef.value.validate(async (valid) => {
    if (valid) {
      try {
        const res = await postJson('huodongbaoming/add', form)
        if (res.code === 0) {
          ElMessage.success('报名成功')
          router.push('/huodongbaoming')
        }
      } catch (error) {
        console.error('提交失败:', error)
      }
    }
  })
}

const goBack = () => {
  router.go(-1)
}

onMounted(() => {
  initData()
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

.add-content {
  max-width: 800px;
  margin: 0 auto;
  padding: 0 20px 40px;
}

.form-card {
  border-radius: var(--radius-md);
  padding: 20px;
}

.img-preview {
  width: 120px;
  height: 120px;
  border-radius: var(--radius-sm);
  overflow: hidden;
  border: 1px solid var(--border-color);
}

.preview-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.form-actions {
  margin-top: 30px;
  text-align: center;
}
</style>
