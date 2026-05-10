/**
 * 项目全局配置
 * 包含项目名称、导航菜单、角色权限等
 */

/** 项目名称 */
export const projectName = '社区文化娱乐管理系统'

/** 前台导航菜单 */
export const indexNav = [
  { name: '活动信息', path: '/huodongxinxi' },
  { name: '在线投票', path: '/vote' },
  { name: '报名记录', path: '/huodongbaoming' },
  { name: '成果展示', path: '/achievement' },
  { name: '社区论坛', path: '/forum' },
  { name: '留言反馈', path: '/messages' }
]

/** 角色菜单配置（与旧版 config.js 保持一致） */
export const menu = [
  {
    roleName: '管理员',
    tableName: 'users',
    hasFrontLogin: '是',
    hasFrontRegister: '否'
  },
  {
    roleName: '用户',
    tableName: 'users',
    hasFrontLogin: '是',
    hasFrontRegister: '否'
  }
]

/**
 * 动态获取后端 API 基础路径
 * Vite 开发环境使用相对路径通过代理，生产环境使用完整路径
 */
export function getBaseUrl() {
  // 开发环境：使用空字符串，依赖 Vite 代理
  if (import.meta.env.DEV) {
    return '/ssml1ro4'
  }
  // 生产环境：根据部署路径决定
  const origin = window.location.protocol + '//' + window.location.host
  const path = window.location.pathname
  if (path.indexOf('/ssml1ro4/') === 0 || path.indexOf('/ssml1ro4') === 0) {
    return origin + '/ssml1ro4'
  }
  return origin
}

/**
 * 获取后台管理系统 URL
 */
export function getAdminUrl() {
  const origin = window.location.protocol + '//' + window.location.host
  const path = window.location.pathname
  if (path.indexOf('/ssml1ro4/') === 0 || path.indexOf('/ssml1ro4') === 0) {
    return origin + '/ssml1ro4/admin/dist/index.html'
  }
  return origin + '/admin/dist/index.html'
}

/**
 * 获取文件服务器基础地址
 */
export function getUploadBaseUrl() {
  if (import.meta.env.DEV) {
    return '/ssml1ro4'
  }

  const origin = window.location.protocol + '//' + window.location.host
  const path = window.location.pathname
  if (path.indexOf('/ssml1ro4/') === 0 || path.indexOf('/ssml1ro4') === 0) {
    return origin + '/ssml1ro4'
  }
  return origin
}

/**
 * 将数据库里的图片字段解析成可访问的 URL
 */
export function resolveUploadUrl(value) {
  if (!value) {
    return ''
  }
  const firstValue = value.split(',')[0].trim().replace(/\\/g, '/')
  
  // 如果是完整的 HTTP URL，需要替换端口号
  if (/^https?:\/\//i.test(firstValue)) {
    // 将 8080 端口替换为当前页面的端口
    const currentPort = window.location.port || (window.location.protocol === 'https:' ? '443' : '80')
    return firstValue.replace(/:8080\//i, ':' + currentPort + '/')
  }

  const fileName = firstValue
    .replace(/^.*\/upload\//i, '')
    .replace(/^.*\/ssml1ro4\/upload\//i, '')
    .replace(/^\/upload\//i, '')
    .replace(/^\/ssml1ro4\/upload\//i, '')
    .replace(/^upload\//i, '')
    .replace(/^\/+/, '')
    .split('/')
    .pop()

  return `${getUploadBaseUrl()}/upload/${fileName}`
}
