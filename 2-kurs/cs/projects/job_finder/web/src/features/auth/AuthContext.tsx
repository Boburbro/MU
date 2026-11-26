import { createContext, useCallback, useContext, useEffect, useMemo, useState, type ReactNode } from 'react'
import { apiClient, setUnauthorizedListener } from '@/core/api/client'
import { authApi } from './authApi'
import type { User } from './types'

export class NotAdminError extends Error {
  constructor() {
    super("Bu panel faqat administratorlar uchun")
    this.name = 'NotAdminError'
  }
}

interface AuthContextValue {
  user: User | null
  /** Boshlang'ich sessiya tekshiruvi tugaguncha `true`. */
  loading: boolean
  login: (username: string, password: string) => Promise<User>
  logout: () => void
}

const AuthContext = createContext<AuthContextValue | null>(null)

export function AuthProvider({ children }: { children: ReactNode }) {
  const [user, setUser] = useState<User | null>(null)
  const [loading, setLoading] = useState(() => apiClient.storage.get() !== null)

  const logout = useCallback(() => {
    apiClient.storage.clear()
    setUser(null)
  }, [])

  // Saqlangan token bo'yicha sessiyani tiklash
  useEffect(() => {
    if (apiClient.storage.get() === null) return
    let cancelled = false
    authApi
      .me()
      .then((me) => {
        if (cancelled) return
        if (me.role === 'admin') setUser(me)
        else apiClient.storage.clear()
      })
      .catch(() => apiClient.storage.clear())
      .finally(() => !cancelled && setLoading(false))
    return () => {
      cancelled = true
    }
  }, [])

  useEffect(() => {
    setUnauthorizedListener(() => setUser(null))
    return () => setUnauthorizedListener(undefined)
  }, [])

  const login = useCallback(async (username: string, password: string) => {
    const res = await authApi.login(username.trim(), password)
    if (res.user.role !== 'admin') throw new NotAdminError()
    apiClient.storage.set(res.access_token)
    setUser(res.user)
    return res.user
  }, [])

  const value = useMemo(() => ({ user, loading, login, logout }), [user, loading, login, logout])
  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>
}

export function useAuth(): AuthContextValue {
  const ctx = useContext(AuthContext)
  if (!ctx) throw new Error('useAuth faqat AuthProvider ichida ishlaydi')
  return ctx
}
