import router from '@/router'
import storage from '@/utils/admin-storage'
import axios from 'axios'
import { getBaseUrl } from './config'

const http = axios.create({
    baseURL: getBaseUrl(),
    timeout: 1000 * 86400,
    withCredentials: true,
    headers: {
        'Content-Type': 'application/json; charset=utf-8'
    }
})

// 请求拦截
http.interceptors.request.use(config => {
    const token = storage.get('Token')
    if (token) {
        config.headers['Token'] = token
    }
    return config
}, error => {
    console.error('Request error:', error)
    return Promise.reject(error)
})

// 响应拦截
http.interceptors.response.use(response => {
    if (response.data && response.data.code === 401) {
        router.push({ path: '/login' })
    }
    return response
}, error => {
    console.error('Response error:', error)
    return Promise.reject(error)
})

// 通用响应处理函数
export function handleResponse(response) {
    return response.data
}

export default http
