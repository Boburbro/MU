import { cn } from '@/core/utils/cn'

export function Spinner({ className }: { className?: string }) {
  return (
    <span
      role="status"
      aria-label="Yuklanmoqda"
      className={cn('inline-block animate-spin rounded-full border-2 border-current border-t-transparent', className ?? 'size-6')}
    />
  )
}
