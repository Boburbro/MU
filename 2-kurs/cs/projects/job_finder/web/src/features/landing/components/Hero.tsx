import { useRef } from 'react'
import { Link } from 'react-router-dom'
import { useMotion } from '@/core/motion/motionContext'
import { scrollToSection } from '@/core/motion/scrollToSection'
import { useParallax } from '@/core/motion/useParallax'
import { useReveal } from '@/core/motion/useReveal'
import { Button } from '@/core/ui/Button'
import { PhoneMockup } from './PhoneMockup'

export function Hero() {
  const { lenis } = useMotion()
  const section = useRef<HTMLElement>(null)
  const copy = useRef<HTMLDivElement>(null)
  const blobA = useRef<HTMLDivElement>(null)
  const blobB = useRef<HTMLDivElement>(null)
  const blobC = useRef<HTMLDivElement>(null)
  const phone = useRef<HTMLDivElement>(null)

  // Har qatlam turli tezlikda: chuqurlik hissi
  useParallax(blobA, 35)
  useParallax(blobB, -25)
  useParallax(blobC, 18)
  useParallax(phone, -12)
  useReveal(copy, { selector: '[data-reveal]' })

  return (
    <section ref={section} id="top" className="relative isolate overflow-hidden pt-28 pb-20 sm:pt-36 sm:pb-28">
      <div className="pointer-events-none absolute inset-0 -z-10">
        <div ref={blobA} className="will-parallax absolute -top-24 -left-24 size-96 rounded-full bg-brand-400/30 blur-3xl" />
        <div ref={blobB} className="will-parallax absolute top-1/3 -right-32 size-[28rem] rounded-full bg-rose-400/25 blur-3xl" />
        <div ref={blobC} className="will-parallax absolute bottom-0 left-1/3 size-72 rounded-full bg-amber-300/20 blur-3xl" />
      </div>

      <div className="mx-auto grid max-w-6xl items-center gap-12 px-4 sm:px-6 lg:grid-cols-2">
        <div ref={copy} className="space-y-6">
          <p data-reveal className="inline-flex rounded-full bg-brand-100 px-4 py-1.5 text-sm font-bold text-brand-700 dark:bg-brand-500/20 dark:text-brand-200">
            Ish izlovchilar va ish beruvchilar uchun
          </p>
          <h1 data-reveal className="text-4xl leading-[1.1] font-extrabold tracking-tight sm:text-5xl lg:text-6xl">
            Orzuingizdagi ishni <span className="text-brand-500">bugun</span> toping
          </h1>
          <p data-reveal className="max-w-xl text-lg text-slate-600 dark:text-slate-300">
            Job Finder: vakansiyalarni qidiring, bir bosishda ariza yuboring, holatini kuzating. Ish beruvchilar uchun
            esa e’lon berish va nomzodlarni boshqarish bir joyda.
          </p>
          <div data-reveal className="flex flex-wrap gap-3">
            <Button size="lg" onClick={() => scrollToSection('features', lenis)}>
              Imkoniyatlar bilan tanishing
            </Button>
            <Link
              to="/admin"
              className="inline-flex h-14 items-center rounded-xl border border-slate-200 px-8 text-base font-semibold hover:bg-white dark:border-slate-700 dark:hover:bg-slate-800"
            >
              Admin panel
            </Link>
          </div>
        </div>

        <div ref={phone} className="will-parallax">
          <PhoneMockup />
        </div>
      </div>
    </section>
  )
}
