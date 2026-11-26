export type Role = 'candidate' | 'employer' | 'admin'

export interface User {
  id: number
  username: string
  role: Role
  is_active: boolean
  created_at?: string | null
}

export interface TokenResponse {
  access_token: string
  token_type: string
  user: User
}
