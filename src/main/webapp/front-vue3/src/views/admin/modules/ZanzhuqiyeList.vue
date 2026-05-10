<template>
  <div class="module-container">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>赞助企业管理</span>
          <el-button type="primary" @click="handleAdd" v-if="isAuth('zanzhuqiye', '新增')">
            <el-icon><Plus /></el-icon>新增
          </el-button>
        </div>
      </template>

      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item label="企业名称">
          <el-input v-model="searchForm.qiyemingcheng" placeholder="请输入企业名称" clearable />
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
        <el-table-column prop="qiyemingcheng" label="企业名称" />
        <el-table-column prop="qiyexinxi" label="企业信息" min-width="180" />
        <el-table-column prop="qiyedizhi" label="企业地址" />
        <el-table-column prop="qiyedianhua" label="企业电话" />
        <el-table-column prop="qiyeyouxiang" label="企业邮箱" />
        <el-table-column prop="xiangguanfuzeren" label="相关负责人" />
        <el-table-column prop="lianxifangshi" label="联系方式" />
        <el-table-column label="图片" width="120">
          <template #default="scope">
            <img v-if="scope.row.tupian" :src="resolveUploadUrl(scope.row.tupian)" width="80" height="80" />
            <span v-else>无图片</span>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="200" fixed="right">
          <template #default="scope">
            <el-button size="small" type="primary" @click="handleEdit(scope.row)" v-if="isAuth('zanzhuqiye', '修改')">
              <el-icon><Edit /></el-icon>编辑
            </el-button>
            <el-button size="small" type="danger" @click="handleDelete(scope.row)" v-if="isAuth('zanzhuqiye', '删除')">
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
      <el-form :model="formData" :rules="formRules" ref="formRef" label-width="120px">
        <el-form-item label="企业名称" prop="qiyemingcheng">
          <el-input v-model="formData.qiyemingcheng" />
        </el-form-item>
        <el-form-item label="企业信息" prop="qiyexinxi">
          <el-input v-model="formData.qiyexinxi" type="textarea" :rows="3" />
        </el-form-item>
        <el-form-item label="企业地址" prop="qiyedizhi">
          <el-input v-model="formData.qiyedizhi" />
        </el-form-item>
        <el-form-item label="企业电话" prop="qiyedianhua">
          <el-input v-model="formData.qiyedianhua" />
        </el-form-item>
        <el-form-item label="企业邮箱" prop="qiyeyouxiang">
          <el-input v-model="formData.qiyeyouxiang" />
        </el-form-item>
        <el-form-item label="相关负责人" prop="xiangguanfuzeren">
          <el-input v-model="formData.xiangguanfuzeren" />
        </el-form-item>
        <el-form-item label="联系方式" prop="lianxifangshi">
          <el-input v-model="formData.lianxifangshi" />
        </el-form-item>
        <el-form-item label="图片">
          <el-input v-model="formData.tupian" placeholder="图片URL" />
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
import { isAuth } from '@/utils/admin-utils'
import { resolveUploadUrl } from '@/utils/config'

const searchForm = ref({ qiyemingcheng: '' })
const tableData = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)
const dialogVisible = ref(false)
const dialogTitle = ref('')
const formRef = ref(null)
const formData = reactive({
  id: null,
  qiyemingcheng: '',
  qiyexinxi: '',
  qiyedizhi: '',
  qiyedianhua: '',
  qiyeyouxiang: '',
  xiangguanfuzeren: '',
  lianxifangshi: '',
  tupian: ''
})

const formRules = {
  qiyemingcheng: [{ required: true, message: '请输入企业名称', trigger: 'blur' }]
}

onMounted(() => loadData())

const loadData = async () => {
  try {
    const params = { page: currentPage.value, limit: pageSize.value }
    if (searchForm.value.qiyemingcheng) params.qiyemingcheng = searchForm.value.qiyemingcheng
    const { data } = await http.get('zanzhuqiye/page', { params })
    if (data && data.code === 0) {
      tableData.value = data.data.list || []
      total.value = data.data.total || 0
    }
  } catch (error) {
    ElMessage.error('加载数据失败')
  }
}

const handleSearch = () => { currentPage.value = 1; loadData() }
const handleReset = () => { searchForm.value = { qiyemingcheng: '' }; handleSearch() }
const handleAdd = () => {
  dialogTitle.value = '新增赞助企业'
  Object.assign(formData, { id: null, qiyemingcheng: '', qiyexinxi: '', qiyedizhi: '', qiyedianhua: '', qiyeyouxiang: '', xiangguanfuzeren: '', lianxifangshi: '', tupian: '' })
  dialogVisible.value = true
}
const handleEdit = (row) => {
  dialogTitle.value = '编辑赞助企业'
  Object.assign(formData, { ...row })
  dialogVisible.value = true
}
const handleDelete = (row) => {
  ElMessageBox.confirm('确定要删除该记录吗?', '提示', { confirmButtonText: '确定', cancelButtonText: '取消', type: 'warning' })
    .then(async () => {
      try {
        const { data } = await http.delete('zanzhuqiye/delete', { data: [row.id] })
        if (data && data.code === 0) { ElMessage.success('删除成功'); loadData() }
        else ElMessage.error(data.msg || '删除失败')
      } catch (error) { ElMessage.error('删除失败') }
    })
}
const handleSubmit = async () => {
  if (!formRef.value) return
  await formRef.value.validate(async (valid) => {
    if (valid) {
      try {
        const url = formData.id ? 'zanzhuqiye/update' : 'zanzhuqiye/save'
        const { data } = await http.post(url, formData)
        if (data && data.code === 0) {
          ElMessage.success(formData.id ? '更新成功' : '添加成功')
          dialogVisible.value = false
          loadData()
        } else ElMessage.error(data.msg || '操作失败')
      } catch (error) { ElMessage.error('操作失败') }
    }
  })
}
const handleSizeChange = (val) => { pageSize.value = val; loadData() }
const handleCurrentChange = (val) => { currentPage.value = val; loadData() }
</script>

<style scoped>
.module-container { padding: 20px; }
.card-header { display: flex; justify-content: space-between; align-items: center; }
.search-form { margin-bottom: 20px; }
</style>
