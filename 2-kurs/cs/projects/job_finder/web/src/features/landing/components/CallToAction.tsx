import { useRef } from 'react'
import { Link } from 'react-router-dom'
import { useParallax } from '@/core/motion/useParallax'
import { useReveal } from '@/core/motion/useReveal'

export function CallToAction() {
  const bg = useRef<HTMLDivElement>(null)
  const copy = useRef<HTMLDivElement>(null)
  useParallax(bg, 25)
  useReveal(copy)

  return (
    <section className="relative isolate mx-4 mb-20 overflow-hidden rounded-3xl bg-slate-900 sm:mx-6">
      <div
        ref={bg}
        aria-hidden="true"
        className="will-parallax absolute -inset-y-16 inset-x-0 -z-10 bg-[radial-gradient(circle_at_30%_30%,#ef4444_0%,transparent_55%),radial-gradient(circle_at_80%_70%,#e11d48_0%,transparent_50%)] opacity-70"
      />
      <div ref={copy} className="mx-auto max-w-3xl px-6 py-20 text-center text-white">
        <h2 className="text-3xl font-extrabold sm:text-4xl">Ish qidirishni bugundan boshlang</h2>
        <p className="mx-auto mt-4 max-w-xl text-white/80">
          Mobil ilovada hisob yarating: faqat username va parol kerak. Platformani boshqaradiganlar uchun admin panel mavjud.
        </p>
        <Link
          to="/admin"
          className="mt-8 inline-flex h-14 items-center rounded-xl bg-white px-8 text-base font-bold text-slate-900 hover:bg-brand-100"
        >
          Admin panelga kirish
        </Link>
      </div>
    </section>
  )
}
