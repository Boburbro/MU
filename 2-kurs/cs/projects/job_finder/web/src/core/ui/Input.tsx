import { useId, type InputHTMLAttributes } from 'react'
import { cn } from '@/core/utils/cn'

interface Props extends InputHTMLAttributes<HTMLInputElement> {
  label: string
  error?: string
}

export function Input({ label, error, className, id, ...rest }: Props) {
  const autoId = useId()
  const inputId = id ?? autoId
  return (
    <div className="space-y-1.5">
      <label htmlFor={inputId} className="text-sm font-medium text-slate-700 dark:text-slate-300">
        {label}
      </label>
      <input
        id={inputId}
        aria-invalid={error ? true : undefined}
        aria-describedby={error ? `${inputId}-error` : undefined}
        {...rest}
        className={cn(
          'h-11 w-full rounded-xl border bg-white px-4 text-sm text-slate-900 outline-none transition-colors',
          'placeholder:text-slate-400 focus:border-brand-500 focus:ring-2 focus:ring-brand-500/20',
          'dark:bg-slate-800 dark:text-white',
          error ? 'border-rose-500' : 'border-slate-200 dark:border-slate-700',
          className,
        )}
      />
      {error && (
        <p id={`${inputId}-error`} className="text-sm text-rose-600">
          {error}
        </p>
      )}
    </div>
  )
}
