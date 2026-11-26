/** Tailwind klasslarini shartli birlashtirish. */
export function cn(...parts: Array<string | false | null | undefined>): string {
  return parts.filter(Boolean).join(' ')
}
