import { screen, waitFor } from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { Route, Routes } from 'react-router-dom'
import { mockApi } from '@/test/mockApi'
import { adminUser, renderWithProviders } from '@/test/renderWithProviders'
import { LoginPage } from './LoginPage'
import { ProtectedRoute } from './ProtectedRoute'

function TestRoutes() {
  return (
    <Routes>
      <Route path="/admin/login" element={<LoginPage />} />
      <Route path="/admin" element={<ProtectedRoute />}>
        <Route index element={<p>Maxfiy kontent</p>} />
      </Route>
    </Routes>
  )
}

async function submitLogin(username: string, password: string) {
  await userEvent.type(screen.getByLabelText('Username'), username)
  await userEvent.type(screen.getByLabelText('Parol'), password)
  await userEvent.click(screen.getByRole('button', { name: 'Kirish' }))
}

beforeEach(() => localStorage.clear())
afterEach(() => vi.unstubAllGlobals())

describe('admin authentication', () => {
  it('redirects anonymous users to the login page', async () => {
    renderWithProviders(<TestRoutes />, { route: '/admin' })
    expect(await screen.findByRole('heading', { name: 'Admin panel' })).toBeInTheDocument()
    expect(screen.queryByText('Maxfiy kontent')).not.toBeInTheDocument()
  })

  it('admin logs in, token is stored and protected page opens', async () => {
    const { calls } = mockApi({
      'POST /auth/login': () => ({ access_token: 'admin-token', token_type: 'bearer', user: adminUser }),
    })
    renderWithProviders(<TestRoutes />, { route: '/admin/login' })
    await submitLogin('  admin ', 'admin12345')
    expect(await screen.findByText('Maxfiy kontent')).toBeInTheDocument()
    expect(localStorage.getItem('jf_admin_token')).toBe('admin-token')
    expect(calls[0].body).toEqual({ username: 'admin', password: 'admin12345' })
  })

  it('non-admin accounts are rejected and no token is stored', async () => {
    mockApi({
      'POST /auth/login': () => ({
        access_token: 'cand-token',
        token_type: 'bearer',
        user: { ...adminUser, role: 'candidate', username: 'ali' },
      }),
    })
    renderWithProviders(<TestRoutes />, { route: '/admin/login' })
    await submitLogin('ali', 'secret1')
    expect(await screen.findByRole('alert')).toHaveTextContent('faqat administratorlar')
    expect(localStorage.getItem('jf_admin_token')).toBeNull()
  })

  it('shows backend error on wrong credentials', async () => {
    mockApi({ 'POST /auth/login': () => ({ status: 401, body: { code: 'unauthorized', detail: "Username yoki parol noto'g'ri" } }) })
    renderWithProviders(<TestRoutes />, { route: '/admin/login' })
    await submitLogin('admin', 'wrongpass')
    expect(await screen.findByRole('alert')).toHaveTextContent("noto'g'ri")
  })

  it('restores an admin session from a saved token', async () => {
    localStorage.setItem('jf_admin_token', 'saved')
    mockApi({ 'GET /auth/me': () => adminUser })
    renderWithProviders(<TestRoutes />, { route: '/admin' })
    expect(await screen.findByText('Maxfiy kontent')).toBeInTheDocument()
  })

  it('drops a saved token that does not belong to an admin', async () => {
    localStorage.setItem('jf_admin_token', 'saved')
    mockApi({ 'GET /auth/me': () => ({ ...adminUser, role: 'employer' }) })
    renderWithProviders(<TestRoutes />, { route: '/admin' })
    expect(await screen.findByRole('heading', { name: 'Admin panel' })).toBeInTheDocument()
    await waitFor(() => expect(localStorage.getItem('jf_admin_token')).toBeNull())
  })
})
