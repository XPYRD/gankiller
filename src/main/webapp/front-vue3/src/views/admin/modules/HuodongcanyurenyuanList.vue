<template>
  <div class="module-container">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>活动参与人员</span>
          <el-button type="primary" @click="handleAdd">
            <el-icon><Plus /></el-icon>新增
          </el-button>
        </div>
      </template>

      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item label="活动标题">
          <el-input v-model="searchForm.huodongbiaoti" placeholder="请输入活动标题" clearable />
        </el-form-item>
        <el-form-item label="活动场地">
          <el-input v-model="searchForm.huodongchangdi" placeholder="请输入活动场地" clearable />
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
        <el-table-column prop="huodongbiaoti" label="活动标题" min-width="160" />
        <el-table-column prop="fabushijian" label="发布时间" width="180" />
        <el-table-column prop="zanzhuqiye" label="赞助企业" min-width="140" />
        <el-table-column prop="huodongneirong" label="活动内容" min-width="180" />
        <el-table-column prop="huodongkaishishijian" label="活动开始时间" width="180" />
        <el-table-column prop="huodongjieshushijian" label="活动结束时间" width="180" />
        <el-table-column prop="fuzeren" label="负责人" width="120" />
        <el-table-column prop="huodongchangdi" label="活动场地" min-width="160" />
        <el-table-column prop="canyurenyuan" label="参与人员" min-width="200" />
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
      <el-form :model="formData" ref="formRef" label-width="100px">
        <el-form-item label="活动标题">
          <el-input v-model="formData.huodongbiaoti" />
        </el-form-item>
        <el-form-item label="发布时间">
          <el-input v-model="formData.fabushijian" />
        </el-form-item>
        <el-form-item label="赞助企业">
          <el-input v-model="formData.zanzhuqiye" />
        </el-form-item>
        <el-form-item label="活动内容">
          <el-input v-model="formData.huodongneirong" type="textarea" :rows="3" />
        </el-form-item>
        <el-form-item label="活动开始时间">
          <el-input v-model="formData.huodongkaishishijian" />
        </el-form-item>
        <el-form-item label="活动结束时间">
          <el-input v-model="formData.huodongjieshushijian" />
        </el-form-item>
        <el-form-item label="负责人">
          <el-input v-model="formData.fuzeren" />
        </el-form-item>
        <el-form-item label="活动场地">
          <el-input v-model="formData.huodongchangdi" />
        </el-form-item>
        <el-form-item label="参与人员">
          <el-input v-model="formData.canyurenyuan" type="textarea" :rows="4" />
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

const searchForm = ref({ huodongbiaoti: '', huodongchangdi: '' })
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
  canyurenyuan: ''
})

onMounted(() => {
  loadData()
})

const loadData = async () => {
  try {
    const params = {
      page: currentPage.value,
      limit: pageSize.value
    }
    if (searchForm.value.huodongbiaoti) params.huodongbiaoti = searchForm.value.huodongbiaoti
    if (searchForm.value.huodongchangdi) params.huodongchangdi = searchForm.value.huodongchangdi

    const { data } = await http.get('huodongcanyurenyuan/page', {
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
  searchForm.value = { huodongbiaoti: '', huodongchangdi: '' }
  handleSearch()
}

const handleAdd = () => {
  dialogTitle.value = '新增'
  Object.assign(formData, {
    id: null,
    huodongbiaoti: '',
    fabushijian: '',
    zanzhuqiye: '',
    huodongneirong: '',
    huodongkaishishijian: '',
    huodongjieshushijian: '',
    fuzeren: '',
    huodongchangdi: '',
    canyurenyuan: ''
  })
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
      const { data } = await http.delete('huodongcanyurenyuan/delete', { data: [row.id] })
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
    const url = formData.id ? 'huodongcanyurenyuan/update' : 'huodongcanyurenyuan/save'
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
