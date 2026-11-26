import { screen, waitFor, within } from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { mockApi } from '@/test/mockApi'
import { renderWithProviders } from '@/test/renderWithProviders'
import { JobsPage } from './JobsPage'

const job = (over: Record<string, unknown> = {}) => ({
  id: 7, company_id: 1, company_name: 'Acme', category_name: 'IT & Dev', title: 'Python dev', city: 'Tashkent',
  job_type: 'remote', salary_min: 800, salary_max: 1500, status: 'open', created_at: '2026-11-10T10:00:00', ...over,
})
const page = (items: unknown[]) => ({ items, total: items.length, offset: 0, limit: 20 })

afterEach(() => vi.unstubAllGlobals())

describe('JobsPage', () => {
  it('lists jobs with salary, type and status', async () => {
    mockApi({ 'GET /admin/jobs': () => page([job()]) })
    renderWithProviders(<JobsPage />)
    expect(await screen.findByText('Python dev')).toBeInTheDocument()
    expect(screen.getByText('$800 – $1,500')).toBeInTheDocument()
    expect(screen.getByText(/Masofaviy/)).toBeInTheDocument()
    expect(within(screen.getByRole('table')).getByText('Ochiq')).toBeInTheDocument()
  })

  it('hides an open job', async () => {
    const { calls } = mockApi({
      'GET /admin/jobs': () => page([job()]),
      'PATCH /admin/jobs/7/status': () => job({ status: 'hidden' }),
    })
    renderWithProviders(<JobsPage />)
    await screen.findByText('Python dev')
    await userEvent.click(screen.getByRole('button', { name: 'Yashirish' }))
    await waitFor(() => expect(calls.find((c) => c.key === 'PATCH /admin/jobs/7/status')?.body).toEqual({ status: 'hidden' }))
  })

  it('shows a hidden job as restorable', async () => {
    const { calls } = mockApi({
      'GET /admin/jobs': () => page([job({ status: 'hidden' })]),
      'PATCH /admin/jobs/7/status': () => job(),
    })
    renderWithProviders(<JobsPage />)
    await screen.findByText('Yashirilgan', { selector: 'span' })
    await userEvent.click(screen.getByRole('button', { name: 'Ko‘rsatish' }))
    await waitFor(() => expect(calls.find((c) => c.key === 'PATCH /admin/jobs/7/status')?.body).toEqual({ status: 'open' }))
  })

  it('deleting requires confirmation', async () => {
    const { calls } = mockApi({
      'GET /admin/jobs': () => page([job()]),
      'DELETE /admin/jobs/7': () => ({ status: 204 }),
    })
    renderWithProviders(<JobsPage />)
    await screen.findByText('Python dev')

    await userEvent.click(screen.getByRole('button', { name: "O'chirish" }))
    const dialog = screen.getByRole('dialog')
    expect(calls.some((c) => c.key === 'DELETE /admin/jobs/7')).toBe(false)

    await userEvent.click(within(dialog).getByRole('button', { name: 'Bekor qilish' }))
    expect(screen.queryByRole('dialog')).not.toBeInTheDocument()
    expect(calls.some((c) => c.key === 'DELETE /admin/jobs/7')).toBe(false)

    await userEvent.click(screen.getByRole('button', { name: "O'chirish" }))
    await userEvent.click(within(screen.getByRole('dialog')).getByRole('button', { name: "O'chirish" }))
    await waitFor(() => expect(calls.some((c) => c.key === 'DELETE /admin/jobs/7')).toBe(true))
  })

  it('status filter is sent to the API and marked pressed', async () => {
    const { calls } = mockApi({ 'GET /admin/jobs': () => page([job()]) })
    renderWithProviders(<JobsPage />)
    await screen.findByText('Python dev')
    const closed = screen.getByRole('button', { name: 'Yopilgan' })
    await userEvent.click(closed)
    await waitFor(() => expect(calls.some((c) => c.search.includes('status=closed'))).toBe(true))
    expect(closed).toHaveAttribute('aria-pressed', 'true')
  })

  it('empty result', async () => {
    mockApi({ 'GET /admin/jobs': () => page([]) })
    renderWithProviders(<JobsPage />)
    expect(await screen.findByText('Vakansiya topilmadi')).toBeInTheDocument()
  })
})
