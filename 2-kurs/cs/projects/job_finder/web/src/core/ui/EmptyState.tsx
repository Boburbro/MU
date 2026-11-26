import type { ReactNode } from 'react'

export function EmptyState({ title, children }: { title: string; children?: ReactNode }) {
  return (
    <div className="flex flex-col items-center gap-2 px-6 py-14 text-center">
      <p className="text-base font-semibold text-slate-900 dark:text-white">{title}</p>
      {children && <p className="text-sm text-slate-500 dark:text-slate-400">{children}</p>}
    </div>
  )
}
