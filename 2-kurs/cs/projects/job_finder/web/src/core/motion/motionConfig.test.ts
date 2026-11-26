import { detectPlatform, type Platform } from '@/core/platform/detectPlatform'
import { getMotionConfig } from './motionConfig'

const p = (over: Partial<Platform>): Platform => ({
  device: 'desktop', os: 'windows', browser: 'chrome', engine: 'blink', isTouch: false, ...over,
})

describe('getMotionConfig', () => {
  it('reduced motion disables everything', () => {
    const c = getMotionConfig(p({}), true)
    expect(c.smoothScroll).toBe(false)
    expect(c.parallax.enabled).toBe(false)
    expect(c.reveal.distance).toBe(0)
    expect(c.allowPin).toBe(false)
  })

  it('desktop Chrome: full Lenis + strongest parallax + pin', () => {
    const c = getMotionConfig(p({}), false)
    expect(c.smoothScroll).toBe(true)
    expect(c.parallax.strength).toBe(1)
    expect(c.allowPin).toBe(true)
    expect(c.normalizeScroll).toBe(false)
  })

  it('desktop Safari (WebKit): softer parallax and lerp', () => {
    const c = getMotionConfig(p({ os: 'mac', browser: 'safari', engine: 'webkit' }), false)
    expect(c.smoothScroll).toBe(true)
    expect(c.parallax.strength).toBeLessThan(1)
    expect(c.lenis.lerp).toBeGreaterThan(0.1)
  })

  it('iOS (Safari and Chrome alike): native scroll, normalizeScroll, minimal parallax, no pin', () => {
    for (const browser of ['safari', 'chrome'] as const) {
      const c = getMotionConfig(p({ device: 'mobile', os: 'ios', browser, engine: 'webkit', isTouch: true }), false)
      expect(c.smoothScroll).toBe(false)
      expect(c.normalizeScroll).toBe(true)
      expect(c.ignoreMobileResize).toBe(true)
      expect(c.allowPin).toBe(false)
      expect(c.parallax.strength).toBeLessThanOrEqual(0.3)
    }
  })

  it('Android Chrome: native scroll, no normalizeScroll, light parallax, 1:1 scrub', () => {
    const c = getMotionConfig(p({ device: 'mobile', os: 'android', isTouch: true }), false)
    expect(c.smoothScroll).toBe(false)
    expect(c.normalizeScroll).toBe(false)
    expect(c.ignoreMobileResize).toBe(true)
    expect(c.scrub).toBe(true)
    expect(c.parallax.strength).toBeGreaterThan(0.25)
    expect(c.parallax.strength).toBeLessThan(0.5)
  })

  it('tablets get a bit more parallax than phones', () => {
    const phone = getMotionConfig(p({ device: 'mobile', os: 'ios', engine: 'webkit' }), false)
    const tablet = getMotionConfig(p({ device: 'tablet', os: 'ios', engine: 'webkit' }), false)
    expect(tablet.parallax.strength).toBeGreaterThan(phone.parallax.strength)
  })

  it('mobile parallax is always weaker than desktop', () => {
    const desktop = getMotionConfig(p({}), false).parallax.strength
    const iphone = detectPlatform('Mozilla/5.0 (iPhone; CPU iPhone OS 18_1 like Mac OS X) AppleWebKit/605.1.15 Version/18.1 Mobile/15E148 Safari/604.1', { maxTouchPoints: 5 })
    expect(getMotionConfig(iphone, false).parallax.strength).toBeLessThan(desktop)
  })

  it('mobile reveal distance is shorter than desktop', () => {
    const desktop = getMotionConfig(p({}), false).reveal.distance
    const mobile = getMotionConfig(p({ device: 'mobile', os: 'android' }), false).reveal.distance
    expect(mobile).toBeLessThan(desktop)
  })
})
