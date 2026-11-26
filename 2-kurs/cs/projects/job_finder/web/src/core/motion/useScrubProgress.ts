import gsap from 'gsap'
import { ScrollTrigger } from 'gsap/ScrollTrigger'
import { useLayoutEffect, type RefObject } from 'react'
import { useMotion } from './motionContext'

gsap.registerPlugin(ScrollTrigger)

/** `line` elementi `container` skrolli bo'yicha yuqoridan pastga to'lib boradi (scaleY 0 -> 1). */
export function useScrubProgress<T extends HTMLElement, L extends HTMLElement>(
  container: RefObject<T | null>,
  line: RefObject<L | null>,
) {
  const { config } = useMotion()

  useLayoutEffect(() => {
    const trigger = container.current
    const bar = line.current
    if (!trigger || !bar) return
    if (!config.parallax.enabled) {
      gsap.set(bar, { scaleY: 1 })
      return
    }
    const ctx = gsap.context(() => {
      gsap.fromTo(
        bar,
        { scaleY: 0, transformOrigin: 'top' },
        {
          scaleY: 1,
          ease: 'none',
          scrollTrigger: { trigger, start: 'top 70%', end: 'bottom 60%', scrub: config.scrub },
        },
      )
    })
    return () => ctx.revert()
  }, [container, line, config])
}
