<template>
  <div class="list-container fade-in-up">
    <div class="page-header">
      <div class="header-content">
        <h2 class="page-title">报名记录</h2>
        <el-breadcrumb separator="/">
          <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
          <el-breadcrumb-item>报名记录</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <div class="list-body">
      <!-- 搜索栏 -->
      <el-card class="search-card" shadow="never">
        <el-form :inline="true" :model="searchForm" class="search-form">
          <el-form-item label="活动标题">
            <el-input v-model="searchForm.huodongbiaoti" placeholder="请输入活动标题" clearable />
          </el-form-item>
          <el-form-item label="姓名">
            <el-input v-model="searchForm.xingming" placeholder="请输入姓名" clearable />
          </el-form-item>
          <el-form-item>
            <el-button type="primary" @click="handleSearch">
              <el-icon><Search /></el-icon> 搜索
            </el-button>
          </el-form-item>
        </el-form>
      </el-card>

      <!-- 数据表格 -->
      <el-card class="table-card" shadow="never" v-loading="loading">
        <el-table v-if="dataList.length > 0" :data="dataList" style="width: 100%" border stripe>
          <el-table-column type="index" label="序号" width="60" align="center" />
          <el-table-column prop="huodongbiaoti" label="活动标题" min-width="150" show-overflow-tooltip />
          <el-table-column prop="zanzhuqiye" label="赞助企业" min-width="120" show-overflow-tooltip />
          <el-table-column label="照片" width="100" align="center">
            <template #default="scope">
              <el-image
                v-if="scope.row.zhaopian"
                style="width: 40px; height: 40px"
                :src="getCover(scope.row.zhaopian)"
                :preview-src-list="[getCover(scope.row.zhaopian)]"
                preview-teleported
                fit="cover"
              />
              <span v-else>无</span>
            </template>
          </el-table-column>
          <el-table-column prop="xingming" label="姓名" width="100" />
          <el-table-column prop="baomingshijian" label="报名时间" width="160" />
          <el-table-column prop="sfsh" label="审核状态" width="100" align="center">
            <template #default="scope">
              <el-tag :type="scope.row.sfsh === '是' ? 'success' : (scope.row.sfsh === '否' ? 'danger' : 'info')">
                {{ scope.row.sfsh || '待审核' }}
              </el-tag>
            </template>
          </el-table-column>
          <el-table-column prop="shhf" label="审核回复" min-width="150" show-overflow-tooltip />
          <el-table-column label="操作" width="100" align="center">
            <template #default="scope">
              <el-button type="primary" link @click="showDetail(scope.row)">详情</el-button>
            </template>
          </el-table-column>
        </el-table>
        <el-empty v-else description="您还没有任何报名记录">
          <el-button type="primary" @click="$router.push('/huodongxinxi')">去浏览活动</el-button>
        </el-empty>

        <!-- 分页 -->
        <div class="pagination-wrapper" v-if="total > 0">
          <el-pagination
            background
            layout="total, prev, pager, next, jumper"
            :total="total"
            :page-size="pageSize"
            :current-page="currentPage"
            @current-change="handleCurrentChange"
          />
        </div>
      </el-card>
    </div>

    <!-- ========== 详情弹窗 ========== -->
    <el-dialog
      v-model="dialogVisible"
      title="报名详情"
      width="680px"
      :close-on-click-modal="true"
      destroy-on-close
      class="detail-dialog"
    >
      <div v-loading="detailLoading" class="dialog-content">
        <el-descriptions :column="2" border size="default">
          <el-descriptions-item label="活动标题" :span="2">{{ detail.huodongbiaoti || '-' }}</el-descriptions-item>
          <el-descriptions-item label="赞助企业">{{ detail.zanzhuqiye || '-' }}</el-descriptions-item>
          <el-descriptions-item label="负责人">{{ detail.fuzeren || '-' }}</el-descriptions-item>
          <el-descriptions-item label="活动开始时间">{{ detail.huodongkaishishijian || '-' }}</el-descriptions-item>
          <el-descriptions-item label="活动结束时间">{{ detail.huodongjieshushijian || '-' }}</el-descriptions-item>
          <el-descriptions-item label="活动场地" :span="2">{{ detail.huodongchangdi || '-' }}</el-descriptions-item>
          <el-descriptions-item label="姓名">{{ detail.xingming || '-' }}</el-descriptions-item>
          <el-descriptions-item label="报名时间">{{ detail.baomingshijian || '-' }}</el-descriptions-item>
          <el-descriptions-item label="审核状态">
            <el-tag :type="detail.sfsh === '是' ? 'success' : (detail.sfsh === '否' ? 'danger' : 'info')">
              {{ detail.sfsh || '待审核' }}
            </el-tag>
          </el-descriptions-item>
          <el-descriptions-item label="审核回复">{{ detail.shhf || '-' }}</el-descriptions-item>
          <el-descriptions-item label="活动照片" :span="2">
            <el-image
              v-if="cover"
              style="width: 160px; height: 120px; border-radius: 8px"
              :src="cover"
              :preview-src-list="[cover]"
              preview-teleported
              fit="cover"
            />
            <span v-else class="no-image">-</span>
          </el-descriptions-item>
        </el-descriptions>
      </div>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { Search } from '@element-plus/icons-vue'
import { get } from '../../utils/http'
import { resolveUploadUrl } from '../../utils/config'

const loading = ref(false)
const dataList = ref([])
const total = ref(0)
const currentPage = ref(1)
const pageSize = ref(10)

const searchForm = reactive({
  huodongbiaoti: '',
  xingming: ''
})

// 详情弹窗相关
const dialogVisible = ref(false)
const detailLoading = ref(false)
const detail = reactive({})

const cover = computed(() => {
  if (!detail.zhaopian) return ''
  return resolveUploadUrl(String(detail.zhaopian).split(',')[0])
})

const fetchList = async () => {
  loading.value = true
  try {
    const params = {
      page: currentPage.value,
      limit: pageSize.value
    }
    if (searchForm.huodongbiaoti) {
      params.huodongbiaoti = `%${searchForm.huodongbiaoti}%`
    }
    if (searchForm.xingming) {
      params.xingming = `%${searchForm.xingming}%`
    }

    const res = await get('huodongbaoming/page', params)
    if (res && res.data) {
      dataList.value = res.data.list
      total.value = res.data.total
    }
  } catch (error) {
    console.error('获取列表失败', error)
  } finally {
    loading.value = false
  }
}

const handleSearch = () => {
  currentPage.value = 1
  fetchList()
}

const handleCurrentChange = (val) => {
  currentPage.value = val
  fetchList()
}

const showDetail = async (row) => {
  dialogVisible.value = true
  detailLoading.value = true
  // 清空旧数据
  Object.keys(detail).forEach(key => delete detail[key])
  try {
    const res = await get(`huodongbaoming/detail/${row.id}`)
    if (res && res.data) {
      Object.assign(detail, res.data)
    }
  } catch (error) {
    console.error('加载详情失败', error)
  } finally {
    detailLoading.value = false
  }
}

const getCover = (imgs) => {
  if (!imgs) return ''
  return imgs.split(',')[0]
}

onMounted(() => {
  fetchList()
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

.list-body {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px 40px;
}

.search-card {
  margin-bottom: 20px;
  border-radius: var(--radius-sm);
}

.search-form {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
}

.table-card {
  border-radius: var(--radius-sm);
}

.pagination-wrapper {
  margin-top: 20px;
  display: flex;
  justify-content: flex-end;
}

.no-image {
  color: var(--text-muted);
}

/* Dialog 样式微调 */
:deep(.detail-dialog .el-dialog__header) {
  padding: 20px 24px 16px;
  border-bottom: 1px solid var(--border-color);
}

:deep(.detail-dialog .el-dialog__body) {
  padding: 24px;
}

.dialog-content {
  min-height: 200px;
}
</style>
