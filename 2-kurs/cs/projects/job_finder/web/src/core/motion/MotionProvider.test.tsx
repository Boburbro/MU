import { render, screen } from '@testing-library/react'
import type { Platform } from '@/core/platform/detectPlatform'
import { MotionProvider } from './MotionProvider'
import { useMotion } from './motionContext'
import { scrollToSection } from './scrollToSection'

function Probe() {
  const { config, platform, lenis } = useMotion()
  return (
    <p data-testid="probe">
      {platform.os}|{config.smoothScroll ? 'lenis' : 'native'}|{config.normalizeScroll ? 'normalize' : 'plain'}|{lenis ? 'has' : 'none'}
    </p>
  )
}

const iphone: Platform = { device: 'mobile', os: 'ios', browser: 'safari', engine: 'webkit', isTouch: true }
const desktop: Platform = { device: 'desktop', os: 'windows', browser: 'chrome', engine: 'blink', isTouch: false }

describe('MotionProvider', () => {
  it('iPhone: native scrolling with normalizeScroll, no Lenis', () => {
    render(<MotionProvider platform={iphone} reducedMotion={false}><Probe /></MotionProvider>)
    expect(screen.getByTestId('probe')).toHaveTextContent('ios|native|normalize|none')
  })

  it('desktop: creates a Lenis instance and tears it down', async () => {
    const { unmount } = render(<MotionProvider platform={desktop} reducedMotion={false}><Probe /></MotionProvider>)
    expect(await screen.findByText(/windows\|lenis\|plain\|has/)).toBeInTheDocument()
    expect(() => unmount()).not.toThrow()
  })

  it('reduced motion forces native scrolling even on desktop', () => {
    render(<MotionProvider platform={desktop} reducedMotion><Probe /></MotionProvider>)
    expect(screen.getByTestId('probe')).toHaveTextContent('windows|native|plain|none')
  })
})

describe('scrollToSection', () => {
  it('uses Lenis when available', () => {
    document.body.innerHTML = '<div id="how"></div>'
    const lenis = { scrollTo: vi.fn() }
    scrollToSection('how', lenis as never)
    expect(lenis.scrollTo).toHaveBeenCalledWith(document.getElementById('how'), { offset: -80 })
  })

  it('falls back to native smooth scroll', () => {
    document.body.innerHTML = '<div id="how"></div>'
    const el = document.getElementById('how')!
    el.scrollIntoView = vi.fn()
    scrollToSection('how', null)
    expect(el.scrollIntoView).toHaveBeenCalledWith({ behavior: 'smooth', block: 'start' })
  })

  it('ignores unknown ids', () => {
    document.body.innerHTML = ''
    expect(() => scrollToSection('missing', null)).not.toThrow()
  })
})
