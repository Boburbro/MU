import { useRef } from 'react'
import { useReveal } from '@/core/motion/useReveal'
import { FeatureCard } from './FeatureCard'

interface Props {
  title: string
  items: Array<{ icon: string; title: string; text: string }>
}

export function FeatureGroup({ title, items }: Props) {
  const ref = useRef<HTMLDivElement>(null)
  useReveal(ref, { selector: '[data-card]' })

  return (
    <div className="space-y-5">
      <h3 className="text-xl font-extrabold">{title}</h3>
      <div ref={ref} className="grid gap-4 sm:grid-cols-2">
        {items.map((item) => (
          <FeatureCard key={item.title} {...item} />
        ))}
      </div>
    </div>
  )
}
