import { useRef } from 'react'
import { useCountUp } from '@/core/motion/useCountUp'

interface Props {
  value: number
  suffix: string
  label: string
}

export function FactItem({ value, suffix, label }: Props) {
  const ref = useRef<HTMLParagraphElement>(null)
  useCountUp(ref, value, suffix)
  return (
    <div className="text-center">
      <p ref={ref} className="text-5xl font-extrabold text-brand-500 tabular-nums" aria-label={`${value}${suffix}`}>
        {value}
        {suffix}
      </p>
      <p className="mt-2 text-sm font-semibold text-slate-600 dark:text-slate-300">{label}</p>
    </div>
  )
}
