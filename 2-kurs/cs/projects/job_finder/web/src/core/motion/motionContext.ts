import { createContext, useContext } from 'react'
import type Lenis from 'lenis'
import type { Platform } from '@/core/platform/detectPlatform'
import { getMotionConfig, type MotionConfig } from './motionConfig'

export interface MotionContextValue {
  platform: Platform
  config: MotionConfig
  lenis: Lenis | null
}

const fallbackPlatform: Platform = { device: 'desktop', os: 'other', browser: 'other', engine: 'other', isTouch: false }

export const MotionContext = createContext<MotionContextValue>({
  platform: fallbackPlatform,
  config: getMotionConfig(fallbackPlatform, true),
  lenis: null,
})

export const useMotion = () => useContext(MotionContext)
