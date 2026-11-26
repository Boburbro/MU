import { useState } from 'react'
import { Card } from '@/core/ui/Card'
import { ConfirmDialog } from '@/core/ui/ConfirmDialog'
import { Input } from '@/core/ui/Input'
import { Pagination } from '@/core/ui/Pagination'
import { Spinner } from '@/core/ui/Spinner'
import { useDebouncedValue } from '@/core/utils/useDebouncedValue'
import type { AdminJob, JobStatus } from '../types'
import { JOBS_PAGE_SIZE, useAdminJobs, useDeleteJob, useSetJobStatus } from './api'
import { JobsTable } from './JobsTable'

const STATUS_FILTERS: Array<{ value: JobStatus | ''; label: string }> = [
  { value: '', label: 'Hammasi' },
  { value: 'open', label: 'Ochiq' },
  { value: 'closed', label: 'Yopilgan' },
  { value: 'hidden', label: 'Yashirilgan' },
]

export function JobsPage() {
  const [search, setSearch] = useState('')
  const [status, setStatus] = useState<JobStatus | ''>('')
  const [offset, setOffset] = useState(0)
  const [toDelete, setToDelete] = useState<AdminJob | null>(null)
  const debounced = useDebouncedValue(search)

  const { data, isPending, error } = useAdminJobs(debounced, status, offset)
  const setJobStatus = useSetJobStatus()
  const deleteJob = useDeleteJob()

  return (
    <section className="space-y-6">
      <header>
        <h1 className="text-2xl font-extrabold">Vakansiyalar</h1>
        <p className="text-sm text-slate-500 dark:text-slate-400">Moderatsiya: yashirish yoki o'chirish</p>
      </header>

      <div className="flex flex-wrap items-end gap-4">
        <div className="w-full sm:w-72">
          <Input
            label="Qidirish"
            placeholder="lavozim yoki tavsif..."
            value={search}
            onChange={(e) => {
              setSearch(e.target.value)
              setOffset(0)
            }}
          />
        </div>
        <div className="flex flex-wrap gap-2" role="group" aria-label="Holat filtri">
          {STATUS_FILTERS.map((f) => (
            <button
              key={f.value}
              aria-pressed={status === f.value}
              onClick={() => {
                setStatus(f.value)
                setOffset(0)
              }}
              className={
                status === f.value
                  ? 'h-11 rounded-xl bg-brand-500 px-4 text-sm font-semibold text-white'
                  : 'h-11 rounded-xl border border-slate-200 px-4 text-sm font-semibold dark:border-slate-700'
              }
            >
              {f.label}
            </button>
          ))}
        </div>
      </div>

      <Card>
        {isPending && (
          <div className="grid place-items-center py-16">
            <Spinner />
          </div>
        )}
        {error && (
          <p role="alert" className="p-6 text-sm text-rose-600">
            {error.message}
          </p>
        )}
        {data && (
          <>
            <JobsTable
              jobs={data.items}
              onToggleHidden={(job) => setJobStatus.mutate({ id: job.id, status: job.status === 'hidden' ? 'open' : 'hidden' })}
              onDelete={setToDelete}
            />
            <Pagination offset={offset} limit={JOBS_PAGE_SIZE} total={data.total} onChange={setOffset} />
          </>
        )}
      </Card>

      <ConfirmDialog
        open={toDelete !== null}
        title="Vakansiyani o'chirish"
        message={`"${toDelete?.title ?? ''}" butunlay o'chiriladi va qaytarib bo'lmaydi.`}
        confirmLabel="O'chirish"
        loading={deleteJob.isPending}
        onCancel={() => setToDelete(null)}
        onConfirm={() => toDelete && deleteJob.mutate(toDelete.id, { onSettled: () => setToDelete(null) })}
      />
    </section>
  )
}
