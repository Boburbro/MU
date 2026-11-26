import { screen } from '@testing-library/react'
import { mockApi } from '@/test/mockApi'
import { renderWithProviders } from '@/test/renderWithProviders'
import { DashboardPage } from './DashboardPage'

afterEach(() => vi.unstubAllGlobals())

describe('DashboardPage', () => {
  it('renders every statistic from the API', async () => {
    mockApi({
      'GET /admin/stats': () => ({ candidates: 12, employers: 3, jobs: 40, open_jobs: 25, applications: 1500 }),
    })
    renderWithProviders(<DashboardPage />)
    expect(await screen.findByText('1,500')).toBeInTheDocument()
    expect(screen.getByText('Nomzodlar').nextElementSibling).toHaveTextContent('12')
    expect(screen.getByText('Ish beruvchilar').nextElementSibling).toHaveTextContent('3')
    expect(screen.getByText('Ochiq vakansiyalar').nextElementSibling).toHaveTextContent('25')
  })

  it('shows an error message and retry', async () => {
    mockApi({ 'GET /admin/stats': () => ({ status: 500, body: { detail: 'Server xatosi' } }) })
    renderWithProviders(<DashboardPage />)
    expect(await screen.findByRole('alert')).toHaveTextContent('Server xatosi')
    expect(screen.getByRole('button', { name: 'Qayta urinish' })).toBeInTheDocument()
  })
})
