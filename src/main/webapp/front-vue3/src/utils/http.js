import axios from 'axios'
import { ElMessage } from 'element-plus'
import { getBaseUrl } from './config'
import router from '../router'

/**
 * Axios 实例封装
 * 统一处理 Token 注入、响应拦截、错误提示
 */
const http = axios.create({
  baseURL: getBaseUrl(),
  timeout: 15000,
  headers: { 'Content-Type': 'application/json; charset=utf-8' }
})

// 请求拦截：注入 Token
http.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('Token')
    if (token) {
      config.headers['Token'] = token
    }
    // 追加时间戳防缓存
    if (config.method === 'get') {
      config.params = { ...config.params, t: Date.now() }
    }
    return config
  },
  (error) => Promise.reject(error)
)

// 响应拦截：统一错误处理
http.interceptors.response.use(
  (response) => {
    const res = response.data
    if (res.code === 0) {
      return res
    }
    // 未登录或权限不足
    if (res.code === 401 || res.code === 403) {
      ElMessage.warning('请先登录')
      router.push('/login')
      return Promise.reject(new Error('未授权'))
    }
    // 业务错误
    ElMessage.error(res.msg || '请求失败')
    return Promise.reject(new Error(res.msg || '请求失败'))
  },
  (error) => {
    const status = error.response?.status
    if (status === 401 || status === 403) {
      router.push('/login')
    } else {
      ElMessage.error('网络请求失败，请检查后端服务')
    }
    return Promise.reject(error)
  }
)

/**
 * 封装 GET 请求
 * @param {string} url - 请求路径（不含 baseUrl）
 * @param {object} params - 查询参数
 */
export function get(url, params = {}) {
  return http.get(url, { params })
}

/**
 * 封装 POST 请求（form 表单格式）
 * @param {string} url - 请求路径
 * @param {object} data - 请求体
 */
export function post(url, data = {}) {
  return http.post(url, data)
}

/**
 * 封装 POST 请求（JSON 格式）
 * @param {string} url - 请求路径
 * @param {object} data - 请求体
 */
export function postJson(url, data = {}) {
  return http.post(url, data, {
    headers: { 'Content-Type': 'application/json' }
  })
}

export default http
