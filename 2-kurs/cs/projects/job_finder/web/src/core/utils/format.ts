import type { JobStatus, JobType } from '@/features/admin/types'
import type { Role } from '@/features/auth/types'

export const jobStatusLabel: Record<JobStatus, string> = { open: 'Ochiq', closed: 'Yopilgan', hidden: 'Yashirilgan' }

export const jobTypeLabel: Record<JobType, string> = {
  full_time: "To'liq stavka",
  part_time: 'Yarim stavka',
  remote: 'Masofaviy',
  internship: 'Amaliyot',
}

export const roleLabel: Record<Role, string> = { candidate: 'Nomzod', employer: 'Ish beruvchi', admin: 'Admin' }

const number = new Intl.NumberFormat('en-US')

export function formatSalary(min: number | null, max: number | null): string {
  if (min == null && max == null) return 'Kelishiladi'
  if (min != null && max != null) return `$${number.format(min)} – $${number.format(max)}`
  if (min != null) return `$${number.format(min)} dan`
  return `$${number.format(max as number)} gacha`
}

export function formatDate(iso: string | null | undefined): string {
  if (!iso) return '—'
  const d = new Date(iso)
  if (Number.isNaN(d.getTime())) return '—'
  const dd = String(d.getDate()).padStart(2, '0')
  const mm = String(d.getMonth() + 1).padStart(2, '0')
  return `${dd}.${mm}.${d.getFullYear()}`
}
