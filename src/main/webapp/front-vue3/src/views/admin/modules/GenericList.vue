<template>
  <div class="module-container">
    <el-card>
      <template #header><div class="card-header"><span>{{ moduleName }}</span><el-button type="primary" @click="handleAdd"><el-icon><Plus /></el-icon>新增</el-button></div></template>
      <el-form :inline="true" :model="searchForm" class="search-form">
        <el-form-item v-for="field in searchFields" :key="field" :label="fieldLabels[field]"><el-input v-model="searchForm[field]" placeholder="请输入" clearable /></el-form-item>
        <el-form-item><el-button type="primary" @click="handleSearch"><el-icon><Search /></el-icon>查询</el-button><el-button @click="handleReset"><el-icon><Refresh /></el-icon>重置</el-button></el-form-item>
      </el-form>
      <el-table :data="tableData" border stripe style="width: 100%">
        <el-table-column prop="id" label="ID" width="80" />
        <el-table-column v-for="col in columns" :key="col.prop" :prop="col.prop" :label="col.label" />
        <el-table-column label="操作" width="200" fixed="right"><template #default="scope"><el-button size="small" type="primary" @click="handleEdit(scope.row)"><el-icon><Edit /></el-icon>编辑</el-button><el-button size="small" type="danger" @click="handleDelete(scope.row)"><el-icon><Delete /></el-icon>删除</el-button></template></el-table-column>
      </el-table>
      <el-pagination :current-page="currentPage" :page-size="pageSize" :page-sizes="[10, 20, 50, 100]" :total="total" layout="total, sizes, prev, pager, next, jumper" @size-change="handleSizeChange" @current-change="handleCurrentChange" style="margin-top: 20px; justify-content: flex-end" />
    </el-card>
    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="600px">
      <el-form :model="formData" ref="formRef" label-width="120px">
        <el-form-item v-for="field in formFields" :key="field" :label="fieldLabels[field]"><el-input v-model="formData[field]" /></el-form-item>
      </el-form>
      <template #footer><el-button @click="dialogVisible = false">取消</el-button><el-button type="primary" @click="handleSubmit">确定</el-button></template>
    </el-dialog>
  </div>
</template>
<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus, Search, Refresh, Edit, Delete } from '@element-plus/icons-vue'
import http from '@/utils/admin-http'

const props = defineProps({
  moduleName: String,
  apiBase: String,
  searchFields: { type: Array, default: () => [] },
  columns: { type: Array, default: () => [] },
  formFields: { type: Array, default: () => [] },
  fieldLabels: { type: Object, default: () => ({}) }
})

const searchForm = ref({})
const tableData = ref([]), currentPage = ref(1), pageSize = ref(10), total = ref(0)
const dialogVisible = ref(false), dialogTitle = ref(''), formRef = ref(null)
const formData = reactive({ id: null })

onMounted(() => loadData())
const loadData = async () => { try { const params = { page: currentPage.value, limit: pageSize.value }; Object.entries(searchForm.value).forEach(([key, value]) => { if (value !== '' && value !== null && value !== undefined) params[key] = value }); const { data } = await http.get(`${props.apiBase}/page`, { params }); if (data && data.code === 0) { tableData.value = data.data.list || []; total.value = data.data.total || 0 } } catch { ElMessage.error('加载失败') } }
const handleSearch = () => { currentPage.value = 1; loadData() }
const handleReset = () => { Object.keys(searchForm.value).forEach(k => searchForm.value[k] = ''); handleSearch() }
const handleAdd = () => { dialogTitle.value = '新增'; props.formFields.forEach(f => formData[f] = ''); formData.id = null; dialogVisible.value = true }
const handleEdit = (row) => { dialogTitle.value = '编辑'; Object.assign(formData, { ...row }); dialogVisible.value = true }
const handleDelete = (row) => { ElMessageBox.confirm('确定删除?', '提示', { type: 'warning' }).then(async () => { try { const { data } = await http.delete(`${props.apiBase}/delete`, { data: [row.id] }); if (data && data.code === 0) { ElMessage.success('成功'); loadData() } } catch { ElMessage.error('失败') } }) }
const handleSubmit = async () => { try { const url = formData.id ? `${props.apiBase}/update` : `${props.apiBase}/save`; const { data } = await http.post(url, formData); if (data && data.code === 0) { ElMessage.success('成功'); dialogVisible.value = false; loadData() } } catch { ElMessage.error('失败') } }
const handleSizeChange = (v) => { pageSize.value = v; loadData() }
const handleCurrentChange = (v) => { currentPage.value = v; loadData() }
</script>
<style scoped>.module-container{padding:20px}.card-header{display:flex;justify-content:space-between;align-items:center}.search-form{margin-bottom:20px}</style>
