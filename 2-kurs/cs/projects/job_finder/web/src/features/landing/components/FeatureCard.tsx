import { Card } from '@/core/ui/Card'

interface Props {
  icon: string
  title: string
  text: string
}

export function FeatureCard({ icon, title, text }: Props) {
  return (
    <Card data-card className="p-6 transition-transform hover:-translate-y-1">
      <span className="mb-4 grid size-12 place-items-center rounded-xl bg-brand-100 text-2xl dark:bg-brand-500/20" aria-hidden="true">
        {icon}
      </span>
      <h3 className="text-lg font-bold">{title}</h3>
      <p className="mt-1.5 text-sm text-slate-600 dark:text-slate-300">{text}</p>
    </Card>
  )
}
