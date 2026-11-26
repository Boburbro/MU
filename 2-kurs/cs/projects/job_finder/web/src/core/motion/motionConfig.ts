import type { Platform } from '@/core/platform/detectPlatform'

export interface MotionConfig {
  /** Lenis (silliq skroll) yoqilganmi. Mobilda native inertsiya yaxshiroq. */
  smoothScroll: boolean
  lenis: { lerp: number; wheelMultiplier: number; touchMultiplier: number; syncTouch: boolean }
  parallax: { enabled: boolean; strength: number }
  /** ScrollTrigger scrub: true = 1:1, son = kechikish (sek). */
  scrub: number | boolean
  /** iOS Safari: manzil paneli o'zgarganda sakrashni oldini oladi. */
  normalizeScroll: boolean
  ignoreMobileResize: boolean
  /** pin (qotirish) mobilda sakrashlarga sabab bo'ladi. */
  allowPin: boolean
  reveal: { distance: number; duration: number; stagger: number }
}

const DESKTOP: MotionConfig = {
  smoothScroll: true,
  lenis: { lerp: 0.1, wheelMultiplier: 1, touchMultiplier: 1, syncTouch: false },
  parallax: { enabled: true, strength: 1 },
  scrub: 1,
  normalizeScroll: false,
  ignoreMobileResize: false,
  allowPin: true,
  reveal: { distance: 48, duration: 0.9, stagger: 0.1 },
}

const REDUCED: MotionConfig = {
  smoothScroll: false,
  lenis: DESKTOP.lenis,
  parallax: { enabled: false, strength: 0 },
  scrub: false,
  normalizeScroll: false,
  ignoreMobileResize: false,
  allowPin: false,
  reveal: { distance: 0, duration: 0.01, stagger: 0 },
}

/**
 * Platformaga mos animatsiya sozlamalari. Toza funksiya: testlanadi.
 *  - desktop Chrome/Edge/Firefox: to'liq Lenis + kuchli parallax
 *  - desktop Safari (WebKit): Lenis biroz yumshoqroq (lerp), parallax kuchsizroq
 *  - iPhone/iPad (barcha brauzerlar WebKit): native skroll, normalizeScroll, minimal parallax
 *  - Android Chrome/Samsung: native skroll, yengil parallax, scrub kechikishsiz
 */
export function getMotionConfig(platform: Platform, reducedMotion: boolean): MotionConfig {
  if (reducedMotion) return REDUCED

  if (platform.device === 'desktop') {
    if (platform.engine === 'webkit') {
      return {
        ...DESKTOP,
        lenis: { ...DESKTOP.lenis, lerp: 0.12 },
        parallax: { enabled: true, strength: 0.8 },
      }
    }
    return DESKTOP
  }

  const isTablet = platform.device === 'tablet'
  const base: MotionConfig = {
    ...DESKTOP,
    smoothScroll: false,
    lenis: { lerp: 0.1, wheelMultiplier: 1, touchMultiplier: 1.2, syncTouch: false },
    ignoreMobileResize: true,
    allowPin: false,
    reveal: { distance: isTablet ? 32 : 24, duration: 0.7, stagger: 0.07 },
  }

  if (platform.os === 'ios') {
    return {
      ...base,
      normalizeScroll: true,
      parallax: { enabled: true, strength: isTablet ? 0.35 : 0.25 },
      scrub: 0.6,
    }
  }

  // Android (Chrome, Samsung Internet, Firefox) va boshqalar
  return {
    ...base,
    normalizeScroll: false,
    parallax: { enabled: true, strength: isTablet ? 0.5 : 0.35 },
    scrub: true,
  }
}
