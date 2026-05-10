<template>
<div class="content">
  <div class="text main-text">欢迎使用 {{this.$project.projectName}}</div>
  
  <!-- 统计卡片 -->
  <el-row :gutter="20" class="statistics-row">
    <el-col :span="6">
      <home-card 
        title="用户总数" 
        title-tag="success"
        title-unit="人"
        :content="userCount"
        content-unit="人"
        bottom-title="较昨日"
        :bottom-content="userGrowth"
        bottom-icon="el-icon-top">
      </home-card>
    </el-col>
    <el-col :span="6">
      <home-card 
        title="活动总数" 
        title-tag="primary"
        title-unit="个"
        :content="activityCount"
        content-unit="个"
        bottom-title="较昨日"
        :bottom-content="activityGrowth"
        bottom-icon="el-icon-top">
      </home-card>
    </el-col>
    <el-col :span="6">
      <home-card 
        title="报名总数" 
        title-tag="warning"
        title-unit="条"
        :content="registrationCount"
        content-unit="条"
        bottom-title="较昨日"
        :bottom-content="registrationGrowth"
        bottom-icon="el-icon-top">
      </home-card>
    </el-col>
    <el-col :span="6">
      <home-card 
        title="场地总数" 
        title-tag="danger"
        title-unit="个"
        :content="venueCount"
        content-unit="个"
        bottom-title="空闲场地"
        :bottom-content="availableVenues"
        bottom-icon="el-icon-success">
      </home-card>
    </el-col>
  </el-row>
  
  <!-- 图表区域 -->
  <el-row :gutter="20" class="chart-row">
    <el-col :span="24">
      <home-chart></home-chart>
    </el-col>
  </el-row>
</div>
</template>
<script>
import router from '@/router/router-static'
import HomeCard from '@/components/home/HomeCard'
import HomeChart from '@/components/home/HomeChart'

export default {
  components: {
    HomeCard,
    HomeChart
  },
  data() {
    return {
      userCount: 0,
      userGrowth: '+0',
      activityCount: 0,
      activityGrowth: '+0',
      registrationCount: 0,
      registrationGrowth: '+0',
      venueCount: 0,
      availableVenues: 0
    }
  },
  mounted(){
    this.init();
    this.loadStatistics();
  },
  methods:{
    init(){
        if(this.$storage.get('Token')){
        this.$http({
            url: `${this.$storage.get('sessionTable')}/session`,
            method: "get"
        }).then(({ data }) => {
            if (data && data.code != 0) {
            router.push({ name: 'login' })
            }
        });
        }else{
            router.push({ name: 'login' })
        }
    },
    loadStatistics() {
      // 加载用户数量
      this.$http({
        url: 'xuesheng/count',
        method: 'get'
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.userCount = data.count || 0
        }
      })
      
      // 加载活动数量
      this.$http({
        url: 'huodongxinxi/count',
        method: 'get'
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.activityCount = data.count || 0
        }
      })
      
      // 加载报名数量
      this.$http({
        url: 'huodongbaoming/count',
        method: 'get'
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.registrationCount = data.count || 0
        }
      })
      
      // 加载场地数量
      this.$http({
        url: 'changdi/count',
        method: 'get'
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.venueCount = data.count || 0
        }
      })
      
      // 加载空闲场地数量
      this.$http({
        url: 'changdi/count',
        method: 'get',
        params: {
          shifoukongxian: '是'
        }
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.availableVenues = data.count || 0
        }
      })
    }
  }
};
</script>

<style lang="scss" scoped>
.content {
  display: flex;
  align-items: center;
  flex-direction: column;
  width: 100%;
  height: 100%;
  min-height: 500px;
  text-align: center;
  padding: 20px;
  .main-text{
    font-size: 38px;
    font-weight: bold;
    margin-top: 20px;
    margin-bottom: 30px;
  }
  .text {
    font-size: 24px;
    font-weight: bold;
    color: #333;
  }
  .statistics-row {
    width: 100%;
    margin-bottom: 20px;
  }
  .chart-row {
    width: 100%;
  }
}
</style>