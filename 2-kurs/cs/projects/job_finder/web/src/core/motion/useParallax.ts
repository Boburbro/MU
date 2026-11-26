import gsap from 'gsap'
import { ScrollTrigger } from 'gsap/ScrollTrigger'
import { useLayoutEffect, type RefObject } from 'react'
import { useMotion } from './motionContext'

gsap.registerPlugin(ScrollTrigger)

/**
 * Elementni skroll bilan vertikal siljitadi (parallax).
 * `speed` — foizda (yPercent); haqiqiy kuch platformaga qarab ko'paytiriladi.
 * Manfiy speed teskari yo'nalish.
 */
export function useParallax<T extends HTMLElement>(ref: RefObject<T | null>, speed = 20) {
  const { config } = useMotion()

  useLayoutEffect(() => {
    const el = ref.current
    if (!el || !config.parallax.enabled || speed === 0) return
    const amount = speed * config.parallax.strength

    const ctx = gsap.context(() => {
      gsap.fromTo(
        el,
        { yPercent: amount },
        {
          yPercent: -amount,
          ease: 'none',
          scrollTrigger: {
            trigger: el.parentElement ?? el,
            start: 'top bottom',
            end: 'bottom top',
            scrub: config.scrub,
          },
        },
      )
    })
    return () => ctx.revert()
  }, [ref, speed, config])
}
