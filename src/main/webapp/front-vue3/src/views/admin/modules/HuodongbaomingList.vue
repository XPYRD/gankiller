<template>
  <div class="module-container">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>活动报名管理</span>
          <el-button v-if="isAuth('huodongbaoming', '新增')" type="primary" @click="handleAdd">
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
        <el-table-column prop="zanzhuqiye" label="赞助企业" min-width="140" />
        <el-table-column prop="huodongneirong" label="活动内容" min-width="180" show-overflow-tooltip />
        <el-table-column prop="huodongkaishishijian" label="开始时间" min-width="160" />
        <el-table-column prop="huodongjieshushijian" label="结束时间" min-width="160" />
        <el-table-column prop="fuzeren" label="负责人" min-width="120" />
        <el-table-column prop="huodongchangdi" label="活动场地" min-width="180" />
        <el-table-column prop="xuehao" label="学号" min-width="120" />
        <el-table-column prop="xingming" label="姓名" min-width="120" />
        <el-table-column prop="baomingshijian" label="报名时间" min-width="140" />
        <el-table-column prop="shhf" label="审核回复" min-width="180" show-overflow-tooltip />
        <el-table-column label="审核状态" min-width="100" align="center">
          <template #default="scope">
            <el-tag :type="scope.row.sfsh === '是' ? 'success' : 'warning'">
              {{ scope.row.sfsh === '是' ? '通过' : '未通过' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="照片" width="120" align="center">
          <template #default="scope">
            <img
              v-if="scope.row.zhaopian"
              :src="resolveUploadUrl(scope.row.zhaopian.split(',')[0])"
              width="80"
              height="80"
              style="object-fit: cover; border-radius: 6px"
            />
            <span v-else>无</span>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="320" fixed="right">
          <template #default="scope">
            <el-button v-if="isAuth('huodongbaoming', '查看')" size="small" @click="handleView(scope.row)">
              <el-icon><View /></el-icon>详情
            </el-button>
            <el-button v-if="isAuth('huodongbaoming', '审核')" size="small" type="success" @click="handleAudit(scope.row)">
              <el-icon><Select /></el-icon>审核
            </el-button>
            <el-button v-if="isAuth('huodongbaoming', '修改')" size="small" type="primary" @click="handleEdit(scope.row)">
              <el-icon><Edit /></el-icon>修改
            </el-button>
            <el-button v-if="isAuth('huodongbaoming', '删除')" size="small" type="danger" @click="handleDelete(scope.row)">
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

    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="820px">
      <el-form :model="formData" :rules="formRules" ref="formRef" label-width="120px">
        <el-row :gutter="16">
          <el-col :span="12">
            <el-form-item label="活动标题" prop="huodongbiaoti">
              <el-input v-model="formData.huodongbiaoti" :readonly="dialogMode !== 'edit'" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="赞助企业" prop="zanzhuqiye">
              <el-input v-model="formData.zanzhuqiye" :readonly="dialogMode !== 'edit'" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="活动内容" prop="huodongneirong">
              <el-input v-model="formData.huodongneirong" :readonly="dialogMode !== 'edit'" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="开始时间" prop="huodongkaishishijian">
              <el-date-picker
                v-model="formData.huodongkaishishijian"
                type="datetime"
                value-format="yyyy-MM-dd HH:mm:ss"
                placeholder="请选择开始时间"
                style="width: 100%"
                :disabled="dialogMode !== 'edit'"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="结束时间" prop="huodongjieshushijian">
              <el-date-picker
                v-model="formData.huodongjieshushijian"
                type="datetime"
                value-format="yyyy-MM-dd HH:mm:ss"
                placeholder="请选择结束时间"
                style="width: 100%"
                :disabled="dialogMode !== 'edit'"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="负责人" prop="fuzeren">
              <el-input v-model="formData.fuzeren" :readonly="dialogMode !== 'edit'" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="活动场地" prop="huodongchangdi">
              <el-input v-model="formData.huodongchangdi" :readonly="dialogMode !== 'edit'" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="照片" prop="zhaopian">
              <el-input v-model="formData.zhaopian" placeholder="请输入图片URL，多个用英文逗号分隔" :readonly="dialogMode !== 'edit'" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="学号" prop="xuehao">
              <el-input v-model="formData.xuehao" :readonly="dialogMode !== 'edit' || formData.xuehaoReadonly" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="姓名" prop="xingming">
              <el-input v-model="formData.xingming" :readonly="dialogMode !== 'edit' || formData.xingmingReadonly" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="报名时间" prop="baomingshijian">
              <el-date-picker
                v-model="formData.baomingshijian"
                type="date"
                value-format="yyyy-MM-dd"
                placeholder="请选择报名时间"
                style="width: 100%"
                :disabled="dialogMode !== 'edit'"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="审核状态" prop="sfsh">
              <el-select v-model="formData.sfsh" placeholder="请选择审核状态" :disabled="dialogMode !== 'audit'">
                <el-option label="通过" value="是" />
                <el-option label="不通过" value="否" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="审核回复" prop="shhf">
              <el-input
                v-model="formData.shhf"
                type="textarea"
                :rows="4"
                placeholder="请输入审核回复"
                :readonly="dialogMode === 'view'"
              />
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="用户ID" prop="userid">
              <el-input v-model="formData.userid" :readonly="dialogMode === 'view'" />
            </el-form-item>
          </el-col>
        </el-row>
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
import { Plus, Search, Refresh, View, Edit, Delete, Select } from '@element-plus/icons-vue'
import http from '@/utils/admin-http'
import { isAuth } from '@/utils/admin-utils'
import { resolveUploadUrl } from '@/utils/config'

const searchForm = ref({ huodongbiaoti: '' })
const tableData = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)

const dialogVisible = ref(false)
const dialogTitle = ref('')
const dialogMode = ref('edit')
const formRef = ref(null)

const emptyForm = () => ({
  id: null,
  huodongbiaoti: '',
  zanzhuqiye: '',
  huodongneirong: '',
  huodongkaishishijian: '',
  huodongjieshushijian: '',
  fuzeren: '',
  huodongchangdi: '',
  zhaopian: '',
  xuehao: '',
  xingming: '',
  baomingshijian: '',
  sfsh: '否',
  shhf: '',
  userid: '',
  xuehaoReadonly: false,
  xingmingReadonly: false
})

const formData = reactive(emptyForm())

const formRules = {
  huodongbiaoti: [{ required: true, message: '请输入活动标题', trigger: 'blur' }],
  zanzhuqiye: [{ required: true, message: '请输入赞助企业', trigger: 'blur' }],
  huodongneirong: [{ required: true, message: '请输入活动内容', trigger: 'blur' }],
  huodongkaishishijian: [{ required: true, message: '请选择开始时间', trigger: 'change' }],
  huodongjieshushijian: [{ required: true, message: '请选择结束时间', trigger: 'change' }],
  fuzeren: [{ required: true, message: '请输入负责人', trigger: 'blur' }],
  huodongchangdi: [{ required: true, message: '请输入活动场地', trigger: 'blur' }],
  baomingshijian: [{ required: true, message: '请选择报名时间', trigger: 'change' }]
}

onMounted(() => {
  loadData()
})

const loadData = async () => {
  try {
    const params = {
      page: currentPage.value,
      limit: pageSize.value
    }
    if (searchForm.value.huodongbiaoti) {
      params.huodongbiaoti = `%${searchForm.value.huodongbiaoti}%`
    }
    const response = await http.get('huodongbaoming/page', {
      params
    })
    if (response.data && response.data.code === 0) {
      tableData.value = response.data.data.list || []
      total.value = response.data.data.total || 0
    } else {
      tableData.value = []
      total.value = 0
    }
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

const fetchSessionInfo = async () => {
  try {
    const response = await http.get('users/session')
    if (response.data && response.data.code === 0) {
      const user = response.data.data || {}
      if (user.xuehao) {
        formData.xuehao = user.xuehao
        formData.xuehaoReadonly = true
      }
      if (user.xingming) {
        formData.xingming = user.xingming
        formData.xingmingReadonly = true
      }
    }
  } catch (error) {
    // ignore session autofill failure
  }
}

const openDialog = (title, mode, row) => {
  dialogTitle.value = title
  dialogMode.value = mode
  Object.assign(formData, emptyForm(), row ? { ...row } : {})
  dialogVisible.value = true
}

const handleAdd = async () => {
  openDialog('新增活动报名', 'edit')
  await fetchSessionInfo()
  formData.baomingshijian = formData.baomingshijian || getCurDate()
}

const handleView = (row) => {
  openDialog('活动报名详情', 'view', row)
}

const handleEdit = async (row) => {
  openDialog('编辑活动报名', 'edit', row)
}

const handleAudit = (row) => {
  openDialog('审核活动报名', 'audit', row)
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确定删除?', '提示', { type: 'warning' }).then(async () => {
    try {
      const response = await http.delete('huodongbaoming/delete', {
        data: [row.id]
      })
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

  await formRef.value.validate(async (valid) => {
    if (!valid) {
      return
    }
    try {
      const payload = { ...formData }
      const url = formData.id ? 'huodongbaoming/update' : 'huodongbaoming/save'
      const response = await http.post(url, payload)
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
  })
}

const handleSizeChange = (value) => {
  pageSize.value = value
  loadData()
}

const handleCurrentChange = (value) => {
  currentPage.value = value
  loadData()
}

function getCurDate() {
  const currentTime = new Date()
  const year = currentTime.getFullYear()
  const month = currentTime.getMonth() + 1 < 10 ? '0' + (currentTime.getMonth() + 1) : currentTime.getMonth() + 1
  const day = currentTime.getDate() < 10 ? '0' + currentTime.getDate() : currentTime.getDate()
  return `${year}-${month}-${day}`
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