import { Button } from './Button'

interface Props {
  offset: number
  limit: number
  total: number
  onChange: (offset: number) => void
}

export function Pagination({ offset, limit, total, onChange }: Props) {
  if (total <= limit) return null
  const page = Math.floor(offset / limit) + 1
  const pages = Math.ceil(total / limit)
  return (
    <nav aria-label="Sahifalar" className="flex items-center justify-between gap-3 px-4 py-3">
      <span className="text-sm text-slate-500 dark:text-slate-400">
        {page} / {pages} sahifa · jami {total}
      </span>
      <div className="flex gap-2">
        <Button variant="secondary" size="sm" disabled={offset === 0} onClick={() => onChange(Math.max(0, offset - limit))}>
          Oldingi
        </Button>
        <Button variant="secondary" size="sm" disabled={offset + limit >= total} onClick={() => onChange(offset + limit)}>
          Keyingi
        </Button>
      </div>
    </nav>
  )
}
