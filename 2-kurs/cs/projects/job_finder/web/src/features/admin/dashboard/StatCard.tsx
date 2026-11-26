import { Card } from '@/core/ui/Card'

interface Props {
  label: string
  value: number
  icon: string
}

export function StatCard({ label, value, icon }: Props) {
  return (
    <Card className="flex items-center gap-4 p-5">
      <span className="grid size-12 shrink-0 place-items-center rounded-xl bg-brand-100 text-xl dark:bg-brand-500/20" aria-hidden="true">
        {icon}
      </span>
      <div>
        <p className="text-sm text-slate-500 dark:text-slate-400">{label}</p>
        <p className="text-2xl font-extrabold tabular-nums">{value.toLocaleString('en-US')}</p>
      </div>
    </Card>
  )
}
