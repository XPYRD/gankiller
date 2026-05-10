<template>
  <div class="module-container">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>场地管理</span>
          <el-button type="primary" @click="handleAdd">
            <el-icon><Plus /></el-icon>新增
          </el-button>
        </div>
      </template>

      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item label="场地编号">
          <el-input v-model="searchForm.changdibianhao" placeholder="请输入场地编号" clearable />
        </el-form-item>
        <el-form-item label="场地名称">
          <el-input v-model="searchForm.changdimingcheng" placeholder="请输入场地名称" clearable />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleSearch">
            <el-icon><Search /></el-icon>查询
          </el-button>
          <el-button @click="handleReset">
            <el-icon><Refresh /></el-icon>重置
          </el-button>
        </el-form-item>
      </el-form>

      <el-table :data="tableData" border stripe style="width: 100%">
        <el-table-column prop="id" label="ID" width="80" />
        <el-table-column prop="changdibianhao" label="场地编号" />
        <el-table-column prop="changdimingcheng" label="场地名称" />
        <el-table-column prop="changdiweizhi" label="场地位置" />
        <el-table-column prop="shifoukongxian" label="是否空闲" />
        <el-table-column prop="addtime" label="创建时间" width="180" />
        <el-table-column label="图片" width="140">
          <template #default="scope">
            <img
              v-if="scope.row.tupian"
              :src="resolveFirstImage(scope.row.tupian)"
              width="80"
              height="80"
              style="object-fit: cover; border-radius: 6px"
            />
            <span v-else>无</span>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="200" fixed="right">
          <template #default="scope">
            <el-button size="small" type="primary" @click="handleEdit(scope.row)">
              <el-icon><Edit /></el-icon>编辑
            </el-button>
            <el-button size="small" type="danger" @click="handleDelete(scope.row)">
              <el-icon><Delete /></el-icon>删除
            </el-button>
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

    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="600px">
      <el-form :model="formData" ref="formRef" label-width="100px">
        <el-form-item label="场地编号">
          <el-input v-model="formData.changdibianhao" />
        </el-form-item>
        <el-form-item label="场地名称">
          <el-input v-model="formData.changdimingcheng" />
        </el-form-item>
        <el-form-item label="场地位置">
          <el-input v-model="formData.changdiweizhi" />
        </el-form-item>
        <el-form-item label="是否空闲">
          <el-select v-model="formData.shifoukongxian" placeholder="请选择是否空闲">
            <el-option label="是" value="是" />
            <el-option label="否" value="否" />
          </el-select>
        </el-form-item>
        <el-form-item label="图片">
          <el-input v-model="formData.tupian" placeholder="请输入图片地址，多个地址用英文逗号分隔" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="handleSubmit">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>
<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus, Search, Refresh, Edit, Delete } from '@element-plus/icons-vue'
import http from '@/utils/admin-http'
import { resolveUploadUrl } from '@/utils/config'

const searchForm = ref({ changdibianhao: '', changdimingcheng: '' })
const tableData = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)
const dialogVisible = ref(false)
const dialogTitle = ref('')
const formRef = ref(null)
const formData = reactive({ id: null, changdibianhao: '', changdimingcheng: '', changdiweizhi: '', shifoukongxian: '', tupian: '' })

onMounted(() => {
  loadData()
})

const resolveFirstImage = (value) => {
  if (!value) return ''
  return resolveUploadUrl(String(value).split(',')[0])
}

const loadData = async () => {
  try {
    const params = {
      page: currentPage.value,
      limit: pageSize.value
    }
    if (searchForm.value.changdibianhao) params.changdibianhao = searchForm.value.changdibianhao
    if (searchForm.value.changdimingcheng) params.changdimingcheng = searchForm.value.changdimingcheng

    const { data } = await http.get('changdi/page', {
      params
    })
    if (data && data.code === 0) {
      tableData.value = data.data.list || []
      total.value = data.data.total || 0
    }
  } catch {
    ElMessage.error('加载失败')
  }
}

const handleSearch = () => {
  currentPage.value = 1
  loadData()
}

const handleReset = () => {
  searchForm.value = { changdibianhao: '', changdimingcheng: '' }
  handleSearch()
}

const handleAdd = () => {
  dialogTitle.value = '新增'
  Object.assign(formData, { id: null, changdibianhao: '', changdimingcheng: '', changdiweizhi: '', shifoukongxian: '', tupian: '' })
  dialogVisible.value = true
}

const handleEdit = (row) => {
  dialogTitle.value = '编辑'
  Object.assign(formData, { ...row })
  dialogVisible.value = true
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确定删除?', '提示', { type: 'warning' }).then(async () => {
    try {
      const { data } = await http.delete('changdi/delete', { data: [row.id] })
      if (data && data.code === 0) {
        ElMessage.success('成功')
        loadData()
      }
    } catch {
      ElMessage.error('失败')
    }
  })
}

const handleSubmit = async () => {
  try {
    const url = formData.id ? 'changdi/update' : 'changdi/save'
    const { data } = await http.post(url, formData)
    if (data && data.code === 0) {
      ElMessage.success('成功')
      dialogVisible.value = false
      loadData()
    }
  } catch {
    ElMessage.error('失败')
  }
}

const handleSizeChange = (v) => {
  pageSize.value = v
  loadData()
}

const handleCurrentChange = (v) => {
  currentPage.value = v
  loadData()
}
</script>
<style scoped>
.module-container{padding:20px}
.card-header{display:flex;justify-content:space-between;align-items:center}
.search-form{margin-bottom:20px}
</style>
