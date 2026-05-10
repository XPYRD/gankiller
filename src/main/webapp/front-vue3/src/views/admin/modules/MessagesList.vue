<template>
  <div class="module-container">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>留言板管理</span>
          <el-button v-if="isAuth('messages', '新增')" type="primary" @click="handleAdd">
            <el-icon><Plus /></el-icon>新增
          </el-button>
        </div>
      </template>

      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item label="用户名">
          <el-input v-model="searchForm.username" placeholder="请输入用户名" clearable />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleSearch"><el-icon><Search /></el-icon>查询</el-button>
          <el-button @click="handleReset"><el-icon><Refresh /></el-icon>重置</el-button>
        </el-form-item>
      </el-form>

      <el-table :data="tableData" border stripe style="width: 100%">
        <el-table-column prop="id" label="ID" width="80" />
        <el-table-column prop="username" label="用户名" min-width="140" />
        <el-table-column prop="content" label="留言内容" min-width="220" show-overflow-tooltip />
        <el-table-column prop="reply" label="回复内容" min-width="220" show-overflow-tooltip />
        <el-table-column label="操作" width="260" fixed="right">
          <template #default="scope">
            <el-button v-if="isAuth('messages', '查看')" size="small" @click="handleView(scope.row)">详情</el-button>
            <el-button v-if="isAuth('messages', '回复')" size="small" type="success" @click="handleReply(scope.row)">回复</el-button>
            <el-button v-if="isAuth('messages', '修改')" size="small" type="primary" @click="handleEdit(scope.row)">修改</el-button>
            <el-button v-if="isAuth('messages', '删除')" size="small" type="danger" @click="handleDelete(scope.row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        :current-page="currentPage"
        :page-size="pageSize"
        :page-sizes="[10, 20, 50, 100]"
        :total="total"
        layout="total, sizes, prev, pager, next, jumper"
        @size-change="handleSizeChange"
        @current-change="handleCurrentChange"
        style="margin-top: 20px; justify-content: flex-end"
      />
    </el-card>

    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="700px">
      <el-form :model="formData" ref="formRef" label-width="100px">
        <el-form-item label="用户ID">
          <el-input v-model="formData.userid" :readonly="dialogMode === 'view'" />
        </el-form-item>
        <el-form-item label="用户名">
          <el-input v-model="formData.username" :readonly="dialogMode === 'view'" />
        </el-form-item>
        <el-form-item label="留言内容">
          <el-input v-model="formData.content" type="textarea" :rows="5" :readonly="dialogMode === 'view'" />
        </el-form-item>
        <el-form-item label="回复内容">
          <el-input v-model="formData.reply" type="textarea" :rows="5" :readonly="dialogMode === 'view'" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button v-if="dialogMode !== 'view'" type="primary" @click="handleSubmit">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus, Search, Refresh } from '@element-plus/icons-vue'
import http from '@/utils/admin-http'
import { isAuth } from '@/utils/admin-utils'

const searchForm = ref({ username: '' })
const tableData = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)
const dialogVisible = ref(false)
const dialogTitle = ref('')
const dialogMode = ref('edit')
const formRef = ref(null)
const formData = reactive({ id: null, userid: '', username: '', content: '', reply: '' })

const normalizePageData = (payload) => {
  if (!payload) {
    return { list: [], total: 0 }
  }
  if (Array.isArray(payload)) {
    return { list: payload, total: payload.length }
  }
  if (Array.isArray(payload.list)) {
    return { list: payload.list, total: Number(payload.total || payload.list.length || 0) }
  }
  if (Array.isArray(payload.records)) {
    return { list: payload.records, total: Number(payload.total || payload.records.length || 0) }
  }
  return { list: [], total: 0 }
}

onMounted(() => loadData())

const loadData = async () => {
  try {
    const params = { page: currentPage.value, limit: pageSize.value, sort: 'id' }
    // 只添加非空的搜索条件
    if (searchForm.value.username && searchForm.value.username.trim()) {
      params.username = '%' + searchForm.value.username.trim() + '%'
    }
    console.log('请求参数:', params)
    const response = await http.get('messages/page', { params })
    console.log('响应数据:', response.data)
    if (response.data && response.data.code === 0) {
      const pageData = normalizePageData(response.data.data)
      console.log('解析后的数据:', pageData)
      tableData.value = pageData.list
      total.value = pageData.total
      return
    }

    console.log('尝试备用接口')
    const fallbackParams = {}
    if (searchForm.value.username && searchForm.value.username.trim()) {
      fallbackParams.username = '%' + searchForm.value.username.trim() + '%'
    }
    const fallback = await http.get('messages/lists', { params: fallbackParams })
    console.log('备用接口响应:', fallback.data)
    if (fallback.data && fallback.data.code === 0) {
      const pageData = normalizePageData(fallback.data.data)
      tableData.value = pageData.list
      total.value = pageData.total
      return
    }

    tableData.value = []
    total.value = 0
  } catch (error) {
    console.error('加载失败详情:', error)
    ElMessage.error('加载失败: ' + (error.message || '未知错误'))
  }
}

const handleSearch = () => {
  currentPage.value = 1
  loadData()
}

const handleReset = () => {
  searchForm.value = { username: '' }
  handleSearch()
}

const openDialog = (title, mode, row) => {
  dialogTitle.value = title
  dialogMode.value = mode
  Object.assign(formData, { id: null, userid: '', username: '', content: '', reply: '', ...(row || {}) })
  dialogVisible.value = true
}

const handleAdd = () => openDialog('新增留言', 'edit')
const handleView = (row) => openDialog('留言详情', 'view', row)
const handleEdit = (row) => openDialog('编辑留言', 'edit', row)
const handleReply = (row) => openDialog('回复留言', 'reply', row)

const handleDelete = (row) => {
  ElMessageBox.confirm('确定删除?', '提示', { type: 'warning' }).then(async () => {
    try {
      const { data } = await http.delete('messages/delete', { data: [row.id] })
      if (data && data.code === 0) {
        ElMessage.success('删除成功')
        loadData()
      } else {
        ElMessage.error(data.msg || '删除失败')
      }
    } catch {
      ElMessage.error('删除失败')
    }
  })
}

const handleSubmit = async () => {
  if (!formRef.value) return
  try {
    const url = formData.id ? 'messages/update' : 'messages/save'
    const { data } = await http.post(url, formData)
    if (data && data.code === 0) {
      ElMessage.success(formData.id ? '更新成功' : '新增成功')
      dialogVisible.value = false
      loadData()
    } else {
      ElMessage.error(data.msg || '操作失败')
    }
  } catch {
    ElMessage.error('操作失败')
  }
}

const handleSizeChange = (value) => {
  pageSize.value = value
  loadData()
}

const handleCurrentChange = (value) => {
  currentPage.value = value
  loadData()
}
</script>

<style scoped>
.module-container {
  padding: 20px;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.search-form {
  margin-bottom: 20px;
}
</style>