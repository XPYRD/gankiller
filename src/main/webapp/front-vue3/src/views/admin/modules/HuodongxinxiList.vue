<template>
  <div class="module-container">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>活动信息管理</span>
          <el-button type="primary" @click="handleAdd">
            <el-icon><Plus /></el-icon>新增
          </el-button>
        </div>
      </template>

      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item label="活动标题">
          <el-input v-model="searchForm.huodongbiaoti" placeholder="请输入活动标题" clearable />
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
        <el-table-column prop="huodongbiaoti" label="活动标题" min-width="180" />
        <el-table-column prop="fabushijian" label="发布时间" min-width="140" />
        <el-table-column prop="zanzhuqiye" label="赞助企业" min-width="140" />
        <el-table-column prop="huodongkaishishijian" label="开始时间" min-width="160" />
        <el-table-column prop="huodongjieshushijian" label="结束时间" min-width="160" />
        <el-table-column prop="fuzeren" label="负责人" min-width="120" />
        <el-table-column prop="huodongchangdi" label="活动场地" min-width="180" />
        <el-table-column label="照片" width="120" align="center">
          <template #default="scope">
            <img
              v-if="scope.row.zhaopian"
              :src="resolveUploadUrl(scope.row.zhaopian)"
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

    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="760px">
      <el-form :model="formData" ref="formRef" label-width="120px">
        <el-form-item label="活动标题" prop="huodongbiaoti">
          <el-input v-model="formData.huodongbiaoti" />
        </el-form-item>
        <el-form-item label="发布时间" prop="fabushijian">
          <el-date-picker
            v-model="formData.fabushijian"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择发布时间"
            style="width: 100%"
          />
        </el-form-item>
        <el-form-item label="赞助企业" prop="zanzhuqiye">
          <el-input v-model="formData.zanzhuqiye" />
        </el-form-item>
        <el-form-item label="开始时间" prop="huodongkaishishijian">
          <el-date-picker
            v-model="formData.huodongkaishishijian"
            type="datetime"
            value-format="yyyy-MM-dd HH:mm:ss"
            placeholder="请选择开始时间"
            style="width: 100%"
          />
        </el-form-item>
        <el-form-item label="结束时间" prop="huodongjieshushijian">
          <el-date-picker
            v-model="formData.huodongjieshushijian"
            type="datetime"
            value-format="yyyy-MM-dd HH:mm:ss"
            placeholder="请选择结束时间"
            style="width: 100%"
          />
        </el-form-item>
        <el-form-item label="负责人" prop="fuzeren">
          <el-input v-model="formData.fuzeren" />
        </el-form-item>
        <el-form-item label="活动场地" prop="huodongchangdi">
          <el-input v-model="formData.huodongchangdi" />
        </el-form-item>
        <el-form-item label="照片" prop="zhaopian">
          <el-input v-model="formData.zhaopian" placeholder="请输入图片URL，多个用英文逗号分隔" />
        </el-form-item>
        <el-form-item label="活动内容" prop="huodongneirong">
          <el-input
            v-model="formData.huodongneirong"
            type="textarea"
            :rows="6"
            placeholder="请输入活动内容"
          />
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

const searchForm = ref({ huodongbiaoti: '' })
const tableData = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)

const dialogVisible = ref(false)
const dialogTitle = ref('')
const formRef = ref(null)
const formData = reactive({
  id: null,
  huodongbiaoti: '',
  fabushijian: '',
  zanzhuqiye: '',
  huodongneirong: '',
  huodongkaishishijian: '',
  huodongjieshushijian: '',
  fuzeren: '',
  huodongchangdi: '',
  zhaopian: ''
})

onMounted(() => {
  loadData()
})

const emptyForm = () => ({
  id: null,
  huodongbiaoti: '',
  fabushijian: '',
  zanzhuqiye: '',
  huodongneirong: '',
  huodongkaishishijian: '',
  huodongjieshushijian: '',
  fuzeren: '',
  huodongchangdi: '',
  zhaopian: ''
})

const extractListData = (payload) => {
  if (!payload) {
    return { list: [], total: 0 }
  }
  if (Array.isArray(payload)) {
    return { list: payload, total: payload.length }
  }
  if (Array.isArray(payload.list)) {
    return { list: payload.list, total: Number(payload.total || payload.list.length || 0) }
  }
  return { list: [], total: 0 }
}

const loadData = async () => {
  try {
    const params = {
      page: currentPage.value,
      limit: pageSize.value,
      ...searchForm.value
    }
    if (!params.huodongbiaoti || !String(params.huodongbiaoti).trim()) {
      delete params.huodongbiaoti
    }
    const response = await http.get('huodongxinxi/page', { params })
    if (response.data && response.data.code === 0) {
      const pageData = extractListData(response.data.data)
      tableData.value = pageData.list || []
      total.value = Number(pageData.total || 0)
      return
    }

    const fallback = await http.get('huodongxinxi/list', { params })
    if (fallback.data && fallback.data.code === 0) {
      const pageData = extractListData(fallback.data.data)
      tableData.value = pageData.list || []
      total.value = Number(pageData.total || 0)
      return
    }

    tableData.value = []
    total.value = 0
  } catch (error) {
    ElMessage.error('加载失败')
  }
}

const handleSearch = () => {
  currentPage.value = 1
  loadData()
}

const handleReset = () => {
  searchForm.value = { huodongbiaoti: '' }
  handleSearch()
}

const handleAdd = () => {
  dialogTitle.value = '新增活动信息'
  Object.assign(formData, emptyForm())
  dialogVisible.value = true
}

const handleEdit = (row) => {
  dialogTitle.value = '编辑活动信息'
  Object.assign(formData, { ...emptyForm(), ...row })
  dialogVisible.value = true
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确定删除?', '提示', { type: 'warning' }).then(async () => {
    try {
      const response = await http.delete('huodongxinxi/delete', { data: [row.id] })
      if (response.data && response.data.code === 0) {
        ElMessage.success('删除成功')
        loadData()
      } else {
        ElMessage.error(response.data.msg || '删除失败')
      }
    } catch (error) {
      ElMessage.error('删除失败')
    }
  })
}

const handleSubmit = async () => {
  if (!formRef.value) return

  try {
    const url = formData.id ? 'huodongxinxi/update' : 'huodongxinxi/save'
    const response = await http.post(url, formData)
    if (response.data && response.data.code === 0) {
      ElMessage.success(formData.id ? '更新成功' : '新增成功')
      dialogVisible.value = false
      loadData()
    } else {
      ElMessage.error(response.data.msg || '操作失败')
    }
  } catch (error) {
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
