import request from '@/utils/request'
import CryptoJS from 'crypto-js'
import { QueryUsersParams, ResetPwdParams, SignupParams, UpdatePermissionParams, UpdateRoleParams, UpdateUserParams } from './typings/user.d'

function sha1(value: string) {
  const hash = CryptoJS.SHA1(value).toString()
  console.log('SHA1 function called with:', value, 'result:', hash)
  return hash
}

export function signup({ email, username, password, phone, organization, scene }: SignupParams) {
  password = sha1(password)
  return request.post('/users/', {
    email,
    username,
    password,
    phone,
    organization,
    scene,
  })
}

export async function login(params: any) {
  const plainPassword = params.password
  const hashedPassword = sha1(plainPassword)
  console.log('Login - Plain password:', plainPassword)
  console.log('Login - SHA1 password:', hashedPassword)

  // Use URLSearchParams instead of FormData to ensure proper encoding
  const urlParams = new URLSearchParams()
  urlParams.append('username', params.username || params.email)
  urlParams.append('password', hashedPassword)

  console.log('Login - URLSearchParams:', urlParams.toString())

  return request({
    method: 'post',
    headers: {
      'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8',
    },
    url: '/api/v1/auth/token',
    data: urlParams.toString(),
  })
}

export function getMeInfo() {
  return request.get('/users/me')
}

export function updateUserInfo(info: UpdateUserParams) {
  return request({
    method: 'patch',
    url: '/users/me',
    data: { ...info },
  })
}

export function forgetPwd(email: string) {
  return request.post(`/password-recovery/${email}`)
}

export function modifyPwd(password: string) {
  password = sha1(password)
  return updateUserInfo({ password })
}
export function resetPwd({ new_password, token }: ResetPwdParams) {
  new_password = sha1(new_password)
  return request.post('/reset-password/', { new_password, token })
}

/**
 * get users, only for super admin
 * @param {object} params
 * {
 *   limit   20
 *   offset  0
 *   state   user state, registered = 1 active = 2 declined = 3 deactivated = 4
 * }
 * @returns
 */
export function getUsers(params: QueryUsersParams) {
  return request.get('/users/', { params })
}

/**
 * @description set user state, only for super admin
 * @export
 * @param {UpdatePermissionParams} { id, state, role }
 */
export function setUserState({ id, state }: UpdatePermissionParams) {
  return request({
    url: `/users/${id}`,
    method: 'patch',
    data: { state },
  })
}

export function setUserRole({ id, role }: UpdateRoleParams) {
  return request({
    url: `/users/${id}`,
    method: 'patch',
    data: { role },
  })
}

export function refreshToken() {
  return request.post('/auth/refresh_token_name')
}
