import { MotionProvider } from '@/core/motion/MotionProvider'
import { CallToAction } from './components/CallToAction'
import { Facts } from './components/Facts'
import { Features } from './components/Features'
import { Footer } from './components/Footer'
import { Hero } from './components/Hero'
import { HowItWorks } from './components/HowItWorks'
import { Navbar } from './components/Navbar'

/** Faqat shu sahifada Lenis/GSAP ishlaydi: admin panel tez va yengil qoladi. */
export default function LandingPage() {
  return (
    <MotionProvider>
      <Navbar />
      <main>
        <Hero />
        <Features />
        <HowItWorks />
        <Facts />
        <CallToAction />
      </main>
      <Footer />
    </MotionProvider>
  )
}
