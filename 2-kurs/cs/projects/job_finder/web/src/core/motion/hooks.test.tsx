import { render, screen } from '@testing-library/react'
import gsap from 'gsap'
import { useRef, type ReactNode } from 'react'
import type { Platform } from '@/core/platform/detectPlatform'
import { getMotionConfig, type MotionConfig } from './motionConfig'
import { MotionContext } from './motionContext'
import { formatCount, useCountUp } from './useCountUp'
import { useParallax } from './useParallax'
import { useReveal } from './useReveal'
import { useScrubProgress } from './useScrubProgress'

const desktop: Platform = { device: 'desktop', os: 'windows', browser: 'chrome', engine: 'blink', isTouch: false }

function withMotion(config: MotionConfig, children: ReactNode) {
  return <MotionContext.Provider value={{ platform: desktop, config, lenis: null }}>{children}</MotionContext.Provider>
}

function ParallaxBox({ speed }: { speed?: number }) {
  const ref = useRef<HTMLDivElement>(null)
  useParallax(ref, speed)
  return (
    <section>
      <div ref={ref}>box</div>
    </section>
  )
}

function RevealBox() {
  const ref = useRef<HTMLDivElement>(null)
  useReveal(ref, { selector: '.item' })
  return (
    <div ref={ref}>
      <p className="item">a</p>
      <p className="item">b</p>
    </div>
  )
}

function Counter() {
  const ref = useRef<HTMLParagraphElement>(null)
  useCountUp(ref, 1234, '+')
  return <p ref={ref} data-testid="count" />
}

function Scrub() {
  const container = useRef<HTMLDivElement>(null)
  const line = useRef<HTMLDivElement>(null)
  useScrubProgress(container, line)
  return (
    <div ref={container}>
      <div ref={line} data-testid="line" />
    </div>
  )
}

afterEach(() => vi.restoreAllMocks())

describe('useParallax', () => {
  it('animates yPercent symmetrically, scaled by platform strength', () => {
    const spy = vi.spyOn(gsap, 'fromTo').mockReturnValue({} as gsap.core.Tween)
    render(withMotion(getMotionConfig(desktop, false), <ParallaxBox speed={20} />))
    const [, from, to] = spy.mock.calls[0]
    expect(from).toEqual({ yPercent: 20 })
    expect(to).toMatchObject({ yPercent: -20, ease: 'none' })
  })

  it('uses weaker movement on mobile', () => {
    const spy = vi.spyOn(gsap, 'fromTo').mockReturnValue({} as gsap.core.Tween)
    const ios: Platform = { device: 'mobile', os: 'ios', browser: 'safari', engine: 'webkit', isTouch: true }
    render(withMotion(getMotionConfig(ios, false), <ParallaxBox speed={20} />))
    const from = spy.mock.calls[0][1] as unknown as { yPercent: number }
    expect(from.yPercent).toBeLessThan(20)
    expect(from.yPercent).toBeGreaterThan(0)
  })

  it('does nothing when parallax is disabled (reduced motion)', () => {
    const spy = vi.spyOn(gsap, 'fromTo')
    render(withMotion(getMotionConfig(desktop, true), <ParallaxBox />))
    expect(spy).not.toHaveBeenCalled()
  })
})

describe('useReveal', () => {
  it('animates selected children with platform distance', () => {
    const spy = vi.spyOn(gsap, 'from').mockReturnValue({} as gsap.core.Tween)
    const config = getMotionConfig(desktop, false)
    render(withMotion(config, <RevealBox />))
    const [targets, vars] = spy.mock.calls[0]
    expect((targets as NodeListOf<Element>).length).toBe(2)
    expect(vars).toMatchObject({ y: config.reveal.distance, opacity: 0, stagger: config.reveal.stagger })
  })

  it('leaves content visible and untouched under reduced motion', () => {
    const spy = vi.spyOn(gsap, 'from')
    render(withMotion(getMotionConfig(desktop, true), <RevealBox />))
    expect(spy).not.toHaveBeenCalled()
    expect(screen.getByText('a')).toBeVisible()
  })
})

describe('useCountUp', () => {
  it('shows the final number immediately under reduced motion', () => {
    render(withMotion(getMotionConfig(desktop, true), <Counter />))
    expect(screen.getByTestId('count')).toHaveTextContent('1,234+')
  })

  it('tweens up to the target', () => {
    vi.spyOn(gsap, 'to').mockImplementation(((state: { value: number }, vars: { value: number; onUpdate: () => void }) => {
      state.value = vars.value
      vars.onUpdate()
      return {} as gsap.core.Tween
    }) as unknown as typeof gsap.to)
    render(withMotion(getMotionConfig(desktop, false), <Counter />))
    expect(screen.getByTestId('count')).toHaveTextContent('1,234+')
  })

  it('formatCount rounds and groups', () => {
    expect(formatCount(1234.6)).toBe('1,235')
    expect(formatCount(7, '%')).toBe('7%')
  })
})

describe('useScrubProgress', () => {
  it('scrubs the line from 0 to 1 when parallax is enabled', () => {
    const spy = vi.spyOn(gsap, 'fromTo').mockReturnValue({} as gsap.core.Tween)
    render(withMotion(getMotionConfig(desktop, false), <Scrub />))
    expect(spy.mock.calls[0][1]).toMatchObject({ scaleY: 0 })
    expect(spy.mock.calls[0][2]).toMatchObject({ scaleY: 1 })
  })

  it('shows a full line without animation under reduced motion', () => {
    const spy = vi.spyOn(gsap, 'fromTo')
    render(withMotion(getMotionConfig(desktop, true), <Scrub />))
    expect(spy).not.toHaveBeenCalled()
  })
})
