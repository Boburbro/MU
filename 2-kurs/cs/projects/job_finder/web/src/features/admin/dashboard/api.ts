import { useQuery } from '@tanstack/react-query'
import { api } from '@/core/api/client'
import type { Stats } from '../types'

export const useStats = () => useQuery({ queryKey: ['admin', 'stats'], queryFn: () => api<Stats>('/admin/stats') })
