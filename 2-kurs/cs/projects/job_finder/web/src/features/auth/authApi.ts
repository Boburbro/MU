import { api } from '@/core/api/client'
import type { TokenResponse, User } from './types'

export const authApi = {
  login: (username: string, password: string) =>
    api<TokenResponse>('/auth/login', { method: 'POST', body: { username, password } }),
  me: () => api<User>('/auth/me'),
}
