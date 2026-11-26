import gsap from 'gsap'
import { ScrollTrigger } from 'gsap/ScrollTrigger'
import { useLayoutEffect, type RefObject } from 'react'
import { useMotion } from './motionContext'

gsap.registerPlugin(ScrollTrigger)

export const formatCount = (value: number, suffix = '') => `${Math.round(value).toLocaleString('en-US')}${suffix}`

/** Raqam 0 dan `target` gacha sanab chiqadi (ko'rinishga kirganda). */
export function useCountUp<T extends HTMLElement>(ref: RefObject<T | null>, target: number, suffix = '') {
  const { config } = useMotion()

  useLayoutEffect(() => {
    const el = ref.current
    if (!el) return
    el.textContent = formatCount(target, suffix)
    if (config.reveal.distance === 0) return

    const state = { value: 0 }
    const ctx = gsap.context(() => {
      gsap.to(state, {
        value: target,
        duration: 1.6,
        ease: 'power2.out',
        onUpdate: () => {
          el.textContent = formatCount(state.value, suffix)
        },
        scrollTrigger: { trigger: el, start: 'top 90%', once: true },
      })
    }, el)
    return () => ctx.revert()
  }, [ref, target, suffix, config])
}
