import gsap from 'gsap'
import { ScrollTrigger } from 'gsap/ScrollTrigger'
import { useLayoutEffect, type RefObject } from 'react'
import { useMotion } from './motionContext'

gsap.registerPlugin(ScrollTrigger)

interface RevealOptions {
  /** Konteyner ichidagi animatsiya qilinadigan bolalar selektori; bo'sh bo'lsa konteynerning o'zi. */
  selector?: string
  delay?: number
}

/** Ko'rinish maydoniga kirganda pastdan yumshoq paydo bo'lish (bir marta). */
export function useReveal<T extends HTMLElement>(ref: RefObject<T | null>, options: RevealOptions = {}) {
  const { config } = useMotion()
  const { selector, delay = 0 } = options

  useLayoutEffect(() => {
    const el = ref.current
    if (!el || config.reveal.distance === 0) return

    const ctx = gsap.context(() => {
      const targets = selector ? el.querySelectorAll(selector) : el
      gsap.from(targets, {
        y: config.reveal.distance,
        opacity: 0,
        duration: config.reveal.duration,
        delay,
        ease: 'power3.out',
        stagger: config.reveal.stagger,
        scrollTrigger: { trigger: el, start: 'top 85%', once: true },
      })
    }, el)
    return () => ctx.revert()
  }, [ref, selector, delay, config])
}
