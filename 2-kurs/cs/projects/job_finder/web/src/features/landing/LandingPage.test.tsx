import { render, screen, within } from '@testing-library/react'
import { MemoryRouter } from 'react-router-dom'
import { candidateFeatures, employerFeatures, facts, steps } from './data'
import LandingPage from './LandingPage'

function renderLanding() {
  // Animatsiyasiz muhit: kontent to'liq ko'rinadi
  window.matchMedia = ((query: string) => ({
    matches: query.includes('reduce'),
    media: query,
    addEventListener: () => {},
    removeEventListener: () => {},
  })) as unknown as typeof window.matchMedia
  return render(
    <MemoryRouter>
      <LandingPage />
    </MemoryRouter>,
  )
}

describe('LandingPage', () => {
  it('renders hero with the main heading and admin links', () => {
    renderLanding()
    expect(screen.getByRole('heading', { level: 1 })).toHaveTextContent('Orzuingizdagi ishni bugun toping')
    expect(screen.getAllByRole('link', { name: /Admin/ }).length).toBeGreaterThanOrEqual(2)
    for (const link of screen.getAllByRole('link', { name: /Admin/ })) expect(link).toHaveAttribute('href', '/admin')
  })

  it('renders all feature cards for both audiences', () => {
    renderLanding()
    for (const f of [...candidateFeatures, ...employerFeatures]) {
      expect(screen.getByRole('heading', { name: f.title })).toBeInTheDocument()
    }
  })

  it('renders every step in order', () => {
    renderLanding()
    const items = within(screen.getByRole('list')).getAllByRole('listitem')
    expect(items).toHaveLength(steps.length)
    steps.forEach((s, i) => expect(items[i]).toHaveTextContent(s.title))
  })

  it('renders facts with final numbers under reduced motion', () => {
    renderLanding()
    for (const fact of facts) expect(screen.getByText(fact.label)).toBeInTheDocument()
    expect(screen.getByText('mobil va web', { exact: false })).toBeInTheDocument()
  })

  it('has navigation anchors for every section', () => {
    renderLanding()
    const nav = screen.getByRole('navigation', { name: "Bo'limlar" })
    expect(within(nav).getAllByRole('button')).toHaveLength(3)
    for (const id of ['features', 'how', 'facts', 'top']) expect(document.getElementById(id)).not.toBeNull()
  })
})
