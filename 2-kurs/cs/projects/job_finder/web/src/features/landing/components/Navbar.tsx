import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { scrollToSection } from '@/core/motion/scrollToSection'
import { useMotion } from '@/core/motion/motionContext'
import { cn } from '@/core/utils/cn'
import { navLinks } from '../data'

export function Navbar() {
  const { lenis } = useMotion()
  const [scrolled, setScrolled] = useState(false)

  useEffect(() => {
    const onScroll = () => setScrolled(window.scrollY > 16)
    onScroll()
    window.addEventListener('scroll', onScroll, { passive: true })
    return () => window.removeEventListener('scroll', onScroll)
  }, [])

  return (
    <header
      className={cn(
        'fixed inset-x-0 top-0 z-40 transition-colors duration-300',
        scrolled && 'border-b border-slate-200/70 bg-white/80 backdrop-blur dark:border-slate-700/70 dark:bg-slate-900/80',
      )}
    >
      <div className="mx-auto flex h-16 max-w-6xl items-center justify-between px-4 sm:px-6">
        <a href="#top" className="flex items-center gap-2 font-extrabold" aria-label="Job Finder">
          <span className="grid size-9 place-items-center rounded-xl bg-brand-500 text-white">💼</span>
          Job Finder
        </a>
        <nav aria-label="Bo'limlar" className="hidden items-center gap-1 md:flex">
          {navLinks.map((link) => (
            <button
              key={link.id}
              onClick={() => scrollToSection(link.id, lenis)}
              className="rounded-lg px-3 py-2 text-sm font-semibold text-slate-600 hover:text-brand-600 dark:text-slate-300"
            >
              {link.label}
            </button>
          ))}
        </nav>
        <Link
          to="/admin"
          className="rounded-xl bg-slate-900 px-4 py-2 text-sm font-semibold text-white hover:bg-slate-700 dark:bg-white dark:text-slate-900"
        >
          Admin
        </Link>
      </div>
    </header>
  )
}
