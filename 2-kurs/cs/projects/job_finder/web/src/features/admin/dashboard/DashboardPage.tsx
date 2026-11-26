import { Spinner } from '@/core/ui/Spinner'
import { useStats } from './api'
import { StatCard } from './StatCard'

export function DashboardPage() {
  const { data, isPending, error, refetch } = useStats()

  return (
    <section className="space-y-6">
      <header>
        <h1 className="text-2xl font-extrabold">Dashboard</h1>
        <p className="text-sm text-slate-500 dark:text-slate-400">Platformaning umumiy ko'rsatkichlari</p>
      </header>

      {isPending && (
        <div className="grid place-items-center py-16">
          <Spinner />
        </div>
      )}

      {error && (
        <p role="alert" className="rounded-xl bg-rose-50 p-4 text-sm text-rose-700 dark:bg-rose-500/10 dark:text-rose-300">
          {error.message}{' '}
          <button className="font-semibold underline" onClick={() => refetch()}>
            Qayta urinish
          </button>
        </p>
      )}

      {data && (
        <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-3">
          <StatCard label="Nomzodlar" value={data.candidates} icon="🧑‍💻" />
          <StatCard label="Ish beruvchilar" value={data.employers} icon="🏢" />
          <StatCard label="Barcha vakansiyalar" value={data.jobs} icon="💼" />
          <StatCard label="Ochiq vakansiyalar" value={data.open_jobs} icon="✅" />
          <StatCard label="Arizalar" value={data.applications} icon="📨" />
        </div>
      )}
    </section>
  )
}
