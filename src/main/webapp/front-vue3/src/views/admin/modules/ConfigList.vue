<template>
  <div class="module-container">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>轮播图管理</span>
          <el-button v-if="isAuth('config', '查看')" type="primary" @click="handleAdd">
            <el-icon><Plus /></el-icon>新增
          </el-button>
        </div>
      </template>

      <el-table :data="tableData" border stripe style="width: 100%">
        <el-table-column prop="id" label="ID" width="80" />
        <el-table-column prop="name" label="名称" min-width="160" />
        <el-table-column label="值" min-width="220">
          <template #default="scope">
            <img v-if="scope.row.value" :src="resolveUploadUrl(scope.row.value.split(',')[0])" width="80" height="80" style="object-fit: cover; border-radius: 6px" />
            <span v-else>无图片</span>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="220" fixed="right">
          <template #default="scope">
            <el-button v-if="isAuth('config', '查看')" size="small" @click="handleView(scope.row)">详情</el-button>
            <el-button v-if="isAuth('config', '修改')" size="small" type="primary" @click="handleEdit(scope.row)">编辑</el-button>
            <el-button v-if="isAuth('config', '删除')" size="small" type="danger" @click="handleDelete(scope.row)">删除</el-button>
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

    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="640px">
      <el-form :model="formData" ref="formRef" label-width="100px">
        <el-form-item label="名称">
          <el-input v-model="formData.name" :readonly="dialogMode === 'view'" />
        </el-form-item>
        <el-form-item label="值">
          <el-input v-model="formData.value" :readonly="dialogMode === 'view'" placeholder="图片URL，多个用英文逗号分隔" />
        </el-form-item>
        <el-form-item v-if="dialogMode === 'view' && formData.value" label="预览">
          <img v-for="(item, index) in formData.value.split(',')" :key="index" :src="resolveUploadUrl(item)" width="100" height="100" style="margin-right: 10px; object-fit: cover" />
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
import { reactive, ref, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus } from '@element-plus/icons-vue'
import http from '@/utils/admin-http'
import { isAuth } from '@/utils/admin-utils'
import { resolveUploadUrl } from '@/utils/config'

const tableData = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)
const dialogVisible = ref(false)
const dialogTitle = ref('')
const dialogMode = ref('edit')
const formRef = ref(null)
const formData = reactive({ id: null, name: '', value: '' })

onMounted(() => loadData())

const loadData = async () => {
  try {
    const { data } = await http.get('config/page', { params: { page: currentPage.value, limit: pageSize.value } })
    if (data && data.code === 0) {
      tableData.value = data.data.list || []
      total.value = data.data.total || 0
    }
  } catch {
    ElMessage.error('加载失败')
  }
}

const handleAdd = () => {
  dialogTitle.value = '新增轮播图'
  dialogMode.value = 'edit'
  Object.assign(formData, { id: null, name: '', value: '' })
  dialogVisible.value = true
}

const handleView = (row) => {
  dialogTitle.value = '轮播图详情'
  dialogMode.value = 'view'
  Object.assign(formData, { ...row })
  dialogVisible.value = true
}

const handleEdit = (row) => {
  dialogTitle.value = '编辑轮播图'
  dialogMode.value = 'edit'
  Object.assign(formData, { ...row })
  dialogVisible.value = true
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确定删除?', '提示', { type: 'warning' }).then(async () => {
    try {
      const { data } = await http.delete('config/delete', { data: [row.id] })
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
  try {
    const url = formData.id ? 'config/update' : 'config/save'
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
</style>