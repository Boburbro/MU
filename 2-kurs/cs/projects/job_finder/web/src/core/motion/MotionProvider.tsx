import gsap from 'gsap'
import { ScrollTrigger } from 'gsap/ScrollTrigger'
import Lenis from 'lenis'
import { useEffect, useMemo, useState, type ReactNode } from 'react'
import { detectCurrentPlatform, type Platform } from '@/core/platform/detectPlatform'
import { MotionContext } from './motionContext'
import { getMotionConfig } from './motionConfig'
import { usePrefersReducedMotion } from './usePrefersReducedMotion'

gsap.registerPlugin(ScrollTrigger)

interface Props {
  children: ReactNode
  /** Testlar va SSR uchun majburiy platforma. */
  platform?: Platform
  reducedMotion?: boolean
}

/**
 * Platformani aniqlaydi, GSAP/ScrollTrigger'ni sozlaydi va kerak bo'lsa Lenis'ni ulaydi.
 * Lenis <-> ScrollTrigger sinxronizatsiyasi: lenis 'scroll' -> ScrollTrigger.update, raf -> gsap.ticker.
 */
export function MotionProvider({ children, platform: platformProp, reducedMotion }: Props) {
  const platform = useMemo(() => platformProp ?? detectCurrentPlatform(), [platformProp])
  const systemReduced = usePrefersReducedMotion()
  const reduced = reducedMotion ?? systemReduced
  const config = useMemo(() => getMotionConfig(platform, reduced), [platform, reduced])
  const [lenis, setLenis] = useState<Lenis | null>(null)

  useEffect(() => {
    ScrollTrigger.config({ ignoreMobileResize: config.ignoreMobileResize })
    if (config.normalizeScroll) ScrollTrigger.normalizeScroll(true)

    let instance: Lenis | null = null
    let tick: ((time: number) => void) | null = null
    if (config.smoothScroll) {
      instance = new Lenis({
        lerp: config.lenis.lerp,
        wheelMultiplier: config.lenis.wheelMultiplier,
        touchMultiplier: config.lenis.touchMultiplier,
        syncTouch: config.lenis.syncTouch,
        autoRaf: false,
      })
      instance.on('scroll', ScrollTrigger.update)
      tick = (time) => instance?.raf(time * 1000)
      gsap.ticker.add(tick)
      gsap.ticker.lagSmoothing(0)
    }
    setLenis(instance)

    return () => {
      if (tick) gsap.ticker.remove(tick)
      instance?.destroy()
      if (config.normalizeScroll) ScrollTrigger.normalizeScroll(false)
      setLenis(null)
    }
  }, [config])

  const value = useMemo(() => ({ platform, config, lenis }), [platform, config, lenis])
  return <MotionContext.Provider value={value}>{children}</MotionContext.Provider>
}
