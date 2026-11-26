import { cn } from './cn'
import { formatDate, formatSalary } from './format'

describe('formatSalary', () => {
  it('range', () => expect(formatSalary(800, 1500)).toBe('$800 – $1,500'))
  it('only min', () => expect(formatSalary(500, null)).toBe('$500 dan'))
  it('only max', () => expect(formatSalary(null, 900)).toBe('$900 gacha'))
  it('none', () => expect(formatSalary(null, null)).toBe('Kelishiladi'))
})

describe('formatDate', () => {
  it('formats iso', () => expect(formatDate('2026-11-05T10:00:00')).toBe('05.11.2026'))
  it('handles empty and invalid', () => {
    expect(formatDate(null)).toBe('—')
    expect(formatDate('nope')).toBe('—')
  })
})

describe('cn', () => {
  it('joins truthy parts only', () => expect(cn('a', false, null, undefined, 'b')).toBe('a b'))
})
