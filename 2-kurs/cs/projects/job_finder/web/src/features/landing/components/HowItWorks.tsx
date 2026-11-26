import { useRef } from 'react'
import { useReveal } from '@/core/motion/useReveal'
import { useScrubProgress } from '@/core/motion/useScrubProgress'
import { steps } from '../data'

export function HowItWorks() {
  const container = useRef<HTMLOListElement>(null)
  const line = useRef<HTMLDivElement>(null)
  useScrubProgress(container, line)
  useReveal(container, { selector: '[data-step]' })

  return (
    <section id="how" className="scroll-mt-20 bg-white py-20 dark:bg-slate-800/40">
      <div className="mx-auto max-w-3xl px-4 sm:px-6">
        <h2 className="text-3xl font-extrabold sm:text-4xl">Qanday ishlaydi</h2>
        <p className="mt-3 text-slate-600 dark:text-slate-300">To‘rt qadamda natijaga.</p>

        <ol ref={container} className="relative mt-12 space-y-10 pl-14">
          {/* Skroll bilan to'lib boradigan chiziq */}
          <div aria-hidden="true" className="absolute top-2 bottom-2 left-5 w-0.5 bg-slate-200 dark:bg-slate-700">
            <div ref={line} className="h-full w-full origin-top bg-brand-500" />
          </div>
          {steps.map((step, index) => (
            <li key={step.title} data-step className="relative">
              <span className="absolute -left-14 grid size-10 place-items-center rounded-full bg-brand-500 font-extrabold text-white ring-4 ring-white dark:ring-slate-900">
                {index + 1}
              </span>
              <h3 className="text-lg font-bold">{step.title}</h3>
              <p className="mt-1 text-slate-600 dark:text-slate-300">{step.text}</p>
            </li>
          ))}
        </ol>
      </div>
    </section>
  )
}
