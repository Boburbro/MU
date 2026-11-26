export type DeviceType = 'desktop' | 'tablet' | 'mobile'
export type OS = 'ios' | 'android' | 'windows' | 'mac' | 'linux' | 'other'
export type Browser = 'safari' | 'chrome' | 'firefox' | 'edge' | 'samsung' | 'other'
/** Render dvigateli: iOS'dagi BARCHA brauzerlar (Chrome ham) WebKit. */
export type Engine = 'webkit' | 'blink' | 'gecko' | 'other'

export interface Platform {
  device: DeviceType
  os: OS
  browser: Browser
  engine: Engine
  isTouch: boolean
}

export interface DetectOptions {
  maxTouchPoints?: number
  width?: number
}

function detectOs(ua: string, touchPoints: number): OS {
  if (/iPhone|iPod|iPad/i.test(ua)) return 'ios'
  // iPadOS 13+ o'zini Mac deb tanishtiradi, lekin sensorli ekran bor.
  if (/Macintosh/i.test(ua) && touchPoints > 1) return 'ios'
  if (/Android/i.test(ua)) return 'android'
  if (/Windows/i.test(ua)) return 'windows'
  if (/Macintosh|Mac OS X/i.test(ua)) return 'mac'
  if (/Linux|X11/i.test(ua)) return 'linux'
  return 'other'
}

function detectBrowser(ua: string): Browser {
  if (/SamsungBrowser/i.test(ua)) return 'samsung'
  if (/EdgA?\/|Edg\//i.test(ua)) return 'edge'
  if (/Firefox|FxiOS/i.test(ua)) return 'firefox'
  if (/Chrome|CriOS|Chromium/i.test(ua)) return 'chrome'
  if (/Safari/i.test(ua)) return 'safari'
  return 'other'
}

function detectEngine(os: OS, browser: Browser): Engine {
  if (os === 'ios') return 'webkit'
  if (browser === 'firefox') return 'gecko'
  if (browser === 'safari') return 'webkit'
  if (browser === 'chrome' || browser === 'edge' || browser === 'samsung') return 'blink'
  return 'other'
}

function detectDevice(ua: string, os: OS, width: number | undefined): DeviceType {
  if (/iPad/i.test(ua) || (os === 'ios' && !/iPhone|iPod/i.test(ua))) return 'tablet'
  if (/iPhone|iPod/i.test(ua)) return 'mobile'
  if (os === 'android') return /Mobile/i.test(ua) ? 'mobile' : 'tablet'
  if (width !== undefined && width < 768 && (os === 'other' || os === 'linux')) return 'mobile'
  return 'desktop'
}

export function detectPlatform(ua: string, options: DetectOptions = {}): Platform {
  const touchPoints = options.maxTouchPoints ?? 0
  const os = detectOs(ua, touchPoints)
  const browser = detectBrowser(ua)
  const device = detectDevice(ua, os, options.width)
  return { device, os, browser, engine: detectEngine(os, browser), isTouch: touchPoints > 0 || device !== 'desktop' }
}

/** Brauzer muhitidan joriy platformani aniqlaydi (SSR/testda xavfsiz). */
export function detectCurrentPlatform(): Platform {
  if (typeof navigator === 'undefined') {
    return { device: 'desktop', os: 'other', browser: 'other', engine: 'other', isTouch: false }
  }
  return detectPlatform(navigator.userAgent, {
    maxTouchPoints: navigator.maxTouchPoints,
    width: typeof window === 'undefined' ? undefined : window.innerWidth,
  })
}
