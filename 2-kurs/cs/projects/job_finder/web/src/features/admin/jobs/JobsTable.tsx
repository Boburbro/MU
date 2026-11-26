import { Button } from '@/core/ui/Button'
import { EmptyState } from '@/core/ui/EmptyState'
import { formatDate, formatSalary, jobTypeLabel } from '@/core/utils/format'
import type { AdminJob } from '../types'
import { JobStatusBadge } from './JobStatusBadge'

interface Props {
  jobs: AdminJob[]
  onToggleHidden: (job: AdminJob) => void
  onDelete: (job: AdminJob) => void
}

export function JobsTable({ jobs, onToggleHidden, onDelete }: Props) {
  if (jobs.length === 0) return <EmptyState title="Vakansiya topilmadi">Filtrlarni o'zgartirib ko'ring.</EmptyState>

  return (
    <div className="overflow-x-auto">
      <table className="w-full min-w-[52rem] text-left text-sm">
        <thead className="border-b border-slate-200 text-xs uppercase text-slate-500 dark:border-slate-700">
          <tr>
            <th className="px-4 py-3">Vakansiya</th>
            <th className="px-4 py-3">Kompaniya</th>
            <th className="px-4 py-3">Maosh</th>
            <th className="px-4 py-3">Holat</th>
            <th className="px-4 py-3">Sana</th>
            <th className="px-4 py-3 text-right">Amallar</th>
          </tr>
        </thead>
        <tbody className="divide-y divide-slate-100 dark:divide-slate-700/60">
          {jobs.map((job) => (
            <tr key={job.id}>
              <td className="px-4 py-3">
                <p className="font-semibold">{job.title}</p>
                <p className="text-xs text-slate-500">
                  {jobTypeLabel[job.job_type]}
                  {job.city ? ` · ${job.city}` : ''}
                </p>
              </td>
              <td className="px-4 py-3">{job.company_name}</td>
              <td className="px-4 py-3 tabular-nums">{formatSalary(job.salary_min, job.salary_max)}</td>
              <td className="px-4 py-3">
                <JobStatusBadge status={job.status} />
              </td>
              <td className="px-4 py-3 text-slate-500">{formatDate(job.created_at)}</td>
              <td className="px-4 py-3">
                <div className="flex justify-end gap-2">
                  <Button size="sm" variant="secondary" onClick={() => onToggleHidden(job)}>
                    {job.status === 'hidden' ? 'Ko‘rsatish' : 'Yashirish'}
                  </Button>
                  <Button size="sm" variant="danger" onClick={() => onDelete(job)}>
                    O'chirish
                  </Button>
                </div>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  )
}
