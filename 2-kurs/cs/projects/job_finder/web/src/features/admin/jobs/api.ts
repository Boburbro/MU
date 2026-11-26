import { keepPreviousData, useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { api } from '@/core/api/client'
import type { AdminJob, JobPage, JobStatus } from '../types'

export const JOBS_PAGE_SIZE = 20

export const useAdminJobs = (q: string, status: JobStatus | '', offset: number) =>
  useQuery({
    queryKey: ['admin', 'jobs', q, status, offset],
    queryFn: () => api<JobPage>('/admin/jobs', { query: { q, status, offset, limit: JOBS_PAGE_SIZE } }),
    placeholderData: keepPreviousData,
  })

export function useSetJobStatus() {
  const qc = useQueryClient()
  return useMutation({
    mutationFn: ({ id, status }: { id: number; status: JobStatus }) =>
      api<AdminJob>(`/admin/jobs/${id}/status`, { method: 'PATCH', body: { status } }),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['admin'] }),
  })
}

export function useDeleteJob() {
  const qc = useQueryClient()
  return useMutation({
    mutationFn: (id: number) => api<void>(`/admin/jobs/${id}`, { method: 'DELETE' }),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['admin'] }),
  })
}
