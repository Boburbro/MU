import type Lenis from 'lenis'

/** Anchor'ga silliq o'tish: Lenis bo'lsa u orqali, aks holda native smooth. */
export function scrollToSection(id: string, lenis: Lenis | null, offset = -80) {
  const el = document.getElementById(id)
  if (!el) return
  if (lenis) lenis.scrollTo(el, { offset })
  else el.scrollIntoView({ behavior: 'smooth', block: 'start' })
}
