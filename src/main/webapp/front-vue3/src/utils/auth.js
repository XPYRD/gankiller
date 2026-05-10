/**
 * 认证与权限相关工具方法
 */

function getStorageString(key) {
  const raw = localStorage.getItem(key)
  if (!raw) return ''
  try {
    const parsed = JSON.parse(raw)
    return typeof parsed === 'string' ? parsed : raw
  } catch (e) {
    return raw
  }
}

/** 获取当前登录角色表名 */
export function getUserTable() {
  return getStorageString('userTable')
}

/** 获取当前登录角色名 */
export function getRole() {
  return getStorageString('role')
}

/** 获取当前用户 Token */
export function getToken() {
  return getStorageString('Token')
}

/** 判断是否已登录 */
export function isLoggedIn() {
  return !!getToken()
}

/** 清除所有登录信息 */
export function clearAuth() {
  const keys = ['Token', 'role', 'userTable', 'sessionTable', 'adminName', 'userid', 'iframeUrl']
  keys.forEach((k) => localStorage.removeItem(k))
}

/** 保存登录信息 */
export function saveAuth({ token, role, userTable, username }) {
  localStorage.setItem('Token', token)
  localStorage.setItem('role', role)
  localStorage.setItem('userTable', userTable)
  localStorage.setItem('sessionTable', userTable)
  localStorage.setItem('adminName', username)
}

/** 保存用户 ID */
export function saveUserId(id) {
  localStorage.setItem('userid', id)
}
