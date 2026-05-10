import { createRouter, createWebHashHistory } from 'vue-router'
import { getRole, getToken } from '@/utils/auth'

const routes = [
  {
    path: '/admin/login',
    name: 'AdminLogin',
    component: () => import('@/views/admin/AdminLogin.vue'),
    meta: { title: '管理员登录' }
  },
  {
    path: '/admin/register',
    name: 'AdminRegister',
    component: () => import('@/views/admin/AdminRegister.vue'),
    meta: { title: '管理员注册' }
  },
  // Admin 后台管理路由
  {
    path: '/admin',
    component: () => import('@/views/admin/AdminLayout.vue'),
    redirect: '/admin/home',
    children: [
      {
        path: 'home',
        name: 'AdminHome',
        component: () => import('@/views/admin/AdminHome.vue'),
        meta: { title: '首页' }
      },
      {
        path: 'center',
        name: 'AdminCenter',
        component: () => import('@/views/admin/AdminCenter.vue'),
        meta: { title: '个人信息' }
      },
      {
        path: 'update-password',
        name: 'AdminUpdatePassword',
        component: () => import('@/views/admin/AdminUpdatePassword.vue'),
        meta: { title: '修改密码' }
      },
      {
        path: 'users',
        name: 'UsersList',
        component: () => import('@/views/admin/modules/XueshengList.vue'),
        meta: { title: '用户管理' }
      },
      {
        path: 'zanzhuqiye',
        name: 'ZanzhuqiyeList',
        component: () => import('@/views/admin/modules/ZanzhuqiyeList.vue'),
        meta: { title: '赞助企业管理' }
      },
      {
        path: 'huodongxinxi',
        name: 'AdminHuodongxinxiList',
        component: () => import('@/views/admin/modules/HuodongxinxiList.vue'),
        meta: { title: '活动信息管理' }
      },
      {
        path: 'changdi',
        name: 'ChangdiList',
        component: () => import('@/views/admin/modules/ChangdiList.vue'),
        meta: { title: '场地管理' }
      },
      {
        path: 'huodongcanyurenyuan',
        name: 'AdminHuodongcanyurenyuanList',
        component: () => import('@/views/admin/modules/HuodongcanyurenyuanList.vue'),
        meta: { title: '活动参与人员' }
      },
      {
        path: 'huodongbaoming',
        name: 'AdminHuodongbaomingList',
        component: () => import('@/views/admin/modules/HuodongbaomingList.vue'),
        meta: { title: '活动报名管理' },
      },
      {
        path: 'huodongbaoming/list',
        redirect: '/admin/huodongbaoming'
      },
      {
        path: 'xinwengao',
        name: 'XinwengaoList',
        component: () => import('@/views/admin/modules/GenericList.vue'),
        meta: { title: '新闻稿管理' },
        props: {
          moduleName: '新闻稿管理',
          apiBase: 'xinwengao',
          searchFields: ['zhuanxieren'],
          columns: [
            { prop: 'zhuanxieren', label: '撰写人' },
            { prop: 'tijiaobumen', label: '提交部门' },
            { prop: 'tijiaoshijian', label: '提交时间' },
            { prop: 'fujian', label: '附件' }
          ],
          formFields: ['zhuanxieren', 'tijiaobumen', 'tijiaoshijian', 'fujian', 'neirong'],
          fieldLabels: {
            zhuanxieren: '撰写人',
            tijiaobumen: '提交部门',
            tijiaoshijian: '提交时间',
            fujian: '附件',
            neirong: '内容'
          }
        }
      },
      {
        path: 'huodongjingfei',
        name: 'HuodongjingfeiList',
        component: () => import('@/views/admin/modules/GenericList.vue'),
        meta: { title: '活动经费管理' },
        props: {
          moduleName: '活动经费管理',
          apiBase: 'huodongjingfei',
          searchFields: ['huodongbiaoti'],
          columns: [
            { prop: 'huodongbiaoti', label: '活动标题' },
            { prop: 'fabushijian', label: '发布时间' },
            { prop: 'zanzhuqiye', label: '赞助企业' },
            { prop: 'huodongjingfei', label: '经费数量' }
          ],
          formFields: ['huodongbiaoti', 'fabushijian', 'zanzhuqiye', 'huodongjingfei'],
          fieldLabels: {
            huodongbiaoti: '活动标题',
            fabushijian: '发布时间',
            zanzhuqiye: '赞助企业',
            huodongjingfei: '经费数量'
          }
        }
      },
      {
        path: 'messages',
        name: 'MessagesList',
        component: () => import('@/views/admin/modules/MessagesList.vue'),
        meta: { title: '留言板管理' },
      },
      {
        path: 'messages/list',
        redirect: '/admin/messages'
      },
      {
        path: 'config',
        name: 'ConfigList',
        component: () => import('@/views/admin/modules/ConfigList.vue'),
        meta: { title: '轮播图管理' },
      },
    ]
  },
  // 前台路由
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/login/LoginView.vue'),
    meta: { title: '登录' }
  },
  {
    path: '/register',
    name: 'Register',
    component: () => import('@/views/register/RegisterView.vue'),
    meta: { title: '注册' }
  },
  {
    path: '/',
    component: () => import('@/layout/MainLayout.vue'),
    redirect: '/home',
    children: [
      {
        path: 'home',
        name: 'Home',
        component: () => import('@/views/home/HomeView.vue'),
        meta: { title: '首页' }
      },
      {
        path: 'huodongxinxi',
        name: 'HuodongxinxiList',
        component: () => import('@/views/huodongxinxi/ListView.vue'),
        meta: { title: '活动信息' }
      },
      {
        path: 'huodongxinxi/:id',
        name: 'HuodongxinxiDetail',
        component: () => import('@/views/huodongxinxi/DetailView.vue'),
        meta: { title: '活动详情' }
      },
      {
        path: 'huodongbaoming',
        name: 'HuodongbaomingList',
        component: () => import('@/views/huodongbaoming/ListView.vue'),
        meta: { title: '活动报名' }
      },
      {
        path: 'huodongbaoming/:id',
        name: 'HuodongbaomingDetail',
        component: () => import('@/views/huodongbaoming/DetailView.vue'),
        meta: { title: '报名详情', requireAuth: true }
      },
      {
        path: 'huodongbaoming/add',
        name: 'HuodongbaomingAdd',
        component: () => import('@/views/huodongbaoming/AddView.vue'),
        meta: { title: '报名提交' }
      },
      {
        path: 'messages',
        name: 'Messages',
        component: () => import('@/views/messages/ListView.vue'),
        meta: { title: '留言反馈' }
      },
      {
        path: 'center',
        name: 'Center',
        component: () => import('@/views/center/CenterView.vue'),
        meta: { title: '个人中心', requireAuth: true }
      },
      {
        path: 'vote',
        name: 'VoteList',
        component: () => import('@/views/vote/ListView.vue'),
        meta: { title: '在线投票' }
      },
      {
        path: 'vote/:id',
        name: 'VoteDetail',
        component: () => import('@/views/vote/DetailView.vue'),
        meta: { title: '投票详情', requireAuth: true }
      },
      {
        path: 'achievement',
        name: 'AchievementList',
        component: () => import('@/views/achievement/ListView.vue'),
        meta: { title: '成果展示' }
      },
      {
        path: 'achievement/:id',
        name: 'AchievementDetail',
        component: () => import('@/views/achievement/DetailView.vue'),
        meta: { title: '成果详情' }
      },
      {
        path: 'forum',
        name: 'ForumList',
        component: () => import('@/views/forum/ListView.vue'),
        meta: { title: '社区论坛' }
      },
      {
        path: 'forum/:id',
        name: 'ForumDetail',
        component: () => import('@/views/forum/DetailView.vue'),
        meta: { title: '帖子详情' }
      },
      {
        path: 'forum/add',
        name: 'ForumAdd',
        component: () => import('@/views/forum/AddView.vue'),
        meta: { title: '发布新帖', requireAuth: true }
      }
    ]
  },
  {
    path: '/:pathMatch(.*)*',
    component: () => import('@/views/admin/AdminNotFound.vue'),
    meta: { title: '404' }
  }
]

const router = createRouter({
  history: createWebHashHistory(),
  routes
})

// 路由守卫：设置页面标题
router.beforeEach((to, from, next) => {
  document.title = to.meta.title ? `${to.meta.title} - 社区文化娱乐管理系统` : '社区文化娱乐管理系统'

  const token = getToken()
  const role = getRole()
  const isAdmin = role === '管理员'
  const isAdminRoute = to.path.startsWith('/admin')

  // 后台路由需要登录
  if (isAdminRoute && !token) {
    next('/admin/login')
    return
  }

  // 已登录管理员禁止进入用户端
  if (!isAdminRoute && token && isAdmin) {
    next('/admin/home')
    return
  }

  // 已登录管理员访问后台登录页时，直接进入后台首页
  if (to.path === '/admin/login' && token && isAdmin) {
    next('/admin/home')
    return
  }

  // 需要认证的前台页面检查登录状态
  if (to.meta.requireAuth && !token) {
    next('/login')
    return
  }

  next()
})

export default router
