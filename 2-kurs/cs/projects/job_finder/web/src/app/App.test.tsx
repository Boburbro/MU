import { render, screen } from '@testing-library/react'
import { App } from './App'

beforeEach(() => {
  localStorage.clear()
  window.history.pushState({}, '', '/')
})

describe('App routing', () => {
  it('anonymous visit to /admin lands on the admin login', async () => {
    window.history.pushState({}, '', '/admin')
    render(<App />)
    expect(await screen.findByRole('heading', { name: 'Admin panel' })).toBeInTheDocument()
  })

  it('unknown routes show 404', async () => {
    window.history.pushState({}, '', '/nope')
    render(<App />)
    expect(await screen.findByText('404')).toBeInTheDocument()
  })

  it('home route renders the landing page', async () => {
    render(<App />)
    expect(await screen.findByRole('heading', { level: 1 })).toHaveTextContent('Orzuingizdagi ishni')
  })
})
