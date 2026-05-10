<template>
  <div class="forum-add-container fade-in-up" v-loading="loading">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">发布新帖子</h2>
        <el-button @click="router.back()">返回</el-button>
      </div>
    </div>

    <div class="form-body">
      <el-card shadow="never">
        <el-form :model="form" label-width="80px">
          <el-form-item label="所属板块">
            <el-select v-model="form.bankuaiId" placeholder="请选择板块" style="width: 100%">
              <el-option
                v-for="item in bankuaiList"
                :key="item.id"
                :label="item.mingcheng"
                :value="item.id"
              />
            </el-select>
          </el-form-item>
          <el-form-item label="帖子标题">
            <el-input v-model="form.title" placeholder="请输入有吸引力的标题" />
          </el-form-item>
          <el-form-item label="正文内容">
            <el-input
              v-model="form.content"
              type="textarea"
              :rows="10"
              placeholder="分享您的想法或生活..."
            />
          </el-form-item>
          <el-form-item>
            <el-button type="primary" size="large" @click="submit">立即发布</el-button>
          </el-form-item>
        </el-form>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { get, post } from '../../utils/http'
import { ElMessage } from 'element-plus'

const router = useRouter()
const loading = ref(false)
const bankuaiList = ref([])
const form = ref({
  title: '',
  content: '',
  bankuaiId: '',
  isdone: '开放',
  parentid: 0
})

const fetchBankuai = async () => {
  try {
    const res = await get('forumbankuai/list', { page: 1, limit: 100 })
    if (res && res.code === 0) {
      bankuaiList.value = res.data.list
    }
  } catch (err) { console.error(err) }
}

const submit = async () => {
  if (!form.value.title || !form.value.bankuaiId || !form.value.content) {
    ElMessage.warning('请填写完整信息')
    return
  }
  
  loading.value = true
  try {
    const res = await post('forumtiezi/save', {
      ...form.value,
      userid: localStorage.getItem('userid'),
      username: localStorage.getItem('adminName') || '热心用户'
    })
    if (res && res.code === 0) {
      ElMessage.success('发布成功！')
      router.push('/forum')
    } else {
      ElMessage.error(res.msg || '发布失败')
    }
  } catch (err) {
    ElMessage.error('网络请求异常')
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  fetchBankuai()
})
</script>

<style scoped>
.form-body { max-width: 800px; margin: 0 auto; padding: 20px 40px; }
</style>
