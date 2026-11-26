import { detectPlatform } from './detectPlatform'

const UA = {
  iphoneSafari:
    'Mozilla/5.0 (iPhone; CPU iPhone OS 18_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.1 Mobile/15E148 Safari/604.1',
  iphoneChrome:
    'Mozilla/5.0 (iPhone; CPU iPhone OS 18_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/130.0.6723.90 Mobile/15E148 Safari/604.1',
  ipadSafariDesktopUa:
    'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.1 Safari/605.1.15',
  androidChrome:
    'Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Mobile Safari/537.36',
  androidTablet:
    'Mozilla/5.0 (Linux; Android 14; SM-X710) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36',
  samsung:
    'Mozilla/5.0 (Linux; Android 14; SM-S918B) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/25.0 Chrome/121.0.0.0 Mobile Safari/537.36',
  windowsChrome:
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36',
  windowsEdge:
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36 Edg/130.0.0.0',
  macSafari:
    'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.1 Safari/605.1.15',
  linuxFirefox: 'Mozilla/5.0 (X11; Linux x86_64; rv:132.0) Gecko/20100101 Firefox/132.0',
}

describe('detectPlatform', () => {
  it('iPhone Safari', () => {
    expect(detectPlatform(UA.iphoneSafari, { maxTouchPoints: 5 })).toEqual({
      device: 'mobile', os: 'ios', browser: 'safari', engine: 'webkit', isTouch: true,
    })
  })

  it('iPhone Chrome is still WebKit', () => {
    const p = detectPlatform(UA.iphoneChrome, { maxTouchPoints: 5 })
    expect(p).toMatchObject({ os: 'ios', browser: 'chrome', engine: 'webkit', device: 'mobile' })
  })

  it('iPadOS pretending to be a Mac is detected via touch points', () => {
    expect(detectPlatform(UA.ipadSafariDesktopUa, { maxTouchPoints: 5 })).toMatchObject({
      os: 'ios', device: 'tablet', engine: 'webkit',
    })
  })

  it('real Mac Safari without touch stays desktop', () => {
    expect(detectPlatform(UA.macSafari, { maxTouchPoints: 0 })).toMatchObject({
      os: 'mac', device: 'desktop', browser: 'safari', engine: 'webkit', isTouch: false,
    })
  })

  it('Android Chrome phone vs tablet', () => {
    expect(detectPlatform(UA.androidChrome, { maxTouchPoints: 5 })).toMatchObject({
      os: 'android', device: 'mobile', browser: 'chrome', engine: 'blink',
    })
    expect(detectPlatform(UA.androidTablet, { maxTouchPoints: 5 })).toMatchObject({ os: 'android', device: 'tablet' })
  })

  it('Samsung Internet', () => {
    expect(detectPlatform(UA.samsung, { maxTouchPoints: 5 })).toMatchObject({ browser: 'samsung', engine: 'blink' })
  })

  it('desktop Chrome, Edge and Firefox', () => {
    expect(detectPlatform(UA.windowsChrome)).toMatchObject({ os: 'windows', browser: 'chrome', engine: 'blink', device: 'desktop' })
    expect(detectPlatform(UA.windowsEdge)).toMatchObject({ browser: 'edge', engine: 'blink' })
    expect(detectPlatform(UA.linuxFirefox)).toMatchObject({ os: 'linux', browser: 'firefox', engine: 'gecko' })
  })

  it('unknown UA falls back safely', () => {
    expect(detectPlatform('')).toMatchObject({ os: 'other', browser: 'other', engine: 'other', device: 'desktop' })
  })
})
