import { keepPreviousData, useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { api } from '@/core/api/client'
import type { User } from '@/features/auth/types'

export const USERS_PAGE_SIZE = 20

export const useUsers = (search: string, offset: number) =>
  useQuery({
    queryKey: ['admin', 'users', search, offset],
    queryFn: () => api<User[]>('/admin/users', { query: { search, offset, limit: USERS_PAGE_SIZE } }),
    placeholderData: keepPreviousData,
  })

export function useSetUserActive() {
  const qc = useQueryClient()
  return useMutation({
    mutationFn: ({ id, isActive }: { id: number; isActive: boolean }) =>
      api<User>(`/admin/users/${id}/active`, { method: 'PATCH', body: { is_active: isActive } }),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['admin'] }),
  })
}
