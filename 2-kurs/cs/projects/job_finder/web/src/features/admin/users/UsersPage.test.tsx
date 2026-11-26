import { screen, waitFor } from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { mockApi } from '@/test/mockApi'
import { renderWithProviders } from '@/test/renderWithProviders'
import { UsersPage } from './UsersPage'

const users = [
  { id: 1, username: 'admin', role: 'admin', is_active: true, created_at: '2026-11-01T10:00:00' },
  { id: 2, username: 'ali', role: 'candidate', is_active: true, created_at: '2026-11-02T10:00:00' },
  { id: 3, username: 'boss', role: 'employer', is_active: false, created_at: '2026-11-03T10:00:00' },
]

afterEach(() => vi.unstubAllGlobals())

describe('UsersPage', () => {
  it('lists users; admins have no block button', async () => {
    mockApi({ 'GET /admin/users': () => users })
    renderWithProviders(<UsersPage />)
    expect(await screen.findByText('@ali')).toBeInTheDocument()
    expect(screen.getByText('Bloklangan')).toBeInTheDocument()
    expect(screen.getAllByRole('button', { name: /Bloklash|Blokdan chiqarish/ })).toHaveLength(2)
  })

  it('blocks an active user via PATCH', async () => {
    const { calls } = mockApi({
      'GET /admin/users': () => users,
      'PATCH /admin/users/2/active': ({ body }) => ({ ...users[1], is_active: (body as { is_active: boolean }).is_active }),
    })
    renderWithProviders(<UsersPage />)
    await screen.findByText('@ali')
    await userEvent.click(screen.getByRole('button', { name: 'Bloklash' }))
    await waitFor(() => expect(calls.some((c) => c.key === 'PATCH /admin/users/2/active')).toBe(true))
    expect(calls.find((c) => c.key === 'PATCH /admin/users/2/active')?.body).toEqual({ is_active: false })
  })

  it('unblocks a blocked user', async () => {
    const { calls } = mockApi({
      'GET /admin/users': () => users,
      'PATCH /admin/users/3/active': () => ({ ...users[2], is_active: true }),
    })
    renderWithProviders(<UsersPage />)
    await screen.findByText('@boss')
    await userEvent.click(screen.getByRole('button', { name: 'Blokdan chiqarish' }))
    await waitFor(() => expect(calls.find((c) => c.key === 'PATCH /admin/users/3/active')?.body).toEqual({ is_active: true }))
  })

  it('debounced search sends the search param', async () => {
    const { calls } = mockApi({ 'GET /admin/users': () => users })
    renderWithProviders(<UsersPage />)
    await screen.findByText('@ali')
    await userEvent.type(screen.getByLabelText('Qidirish'), 'ali')
    await waitFor(() => expect(calls.some((c) => c.search.includes('search=ali'))).toBe(true), { timeout: 2000 })
  })

  it('shows empty state', async () => {
    mockApi({ 'GET /admin/users': () => [] })
    renderWithProviders(<UsersPage />)
    expect(await screen.findByText('Foydalanuvchi topilmadi')).toBeInTheDocument()
  })
})
