import { screen, waitFor } from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { mockApi } from '@/test/mockApi'
import { renderWithProviders } from '@/test/renderWithProviders'
import { CategoriesPage } from './CategoriesPage'

afterEach(() => vi.unstubAllGlobals())

describe('CategoriesPage', () => {
  it('lists categories', async () => {
    mockApi({ 'GET /categories': () => [{ id: 1, name: 'IT & Dev' }, { id: 2, name: 'Design' }] })
    renderWithProviders(<CategoriesPage />)
    expect(await screen.findByText('IT & Dev')).toBeInTheDocument()
    expect(screen.getByText('Design')).toBeInTheDocument()
  })

  it('add button is disabled for too short names, then posts the trimmed name', async () => {
    const { calls } = mockApi({
      'GET /categories': () => [],
      'POST /admin/categories': ({ body }) => ({ status: 201, body: { id: 9, name: (body as { name: string }).name } }),
    })
    renderWithProviders(<CategoriesPage />)
    await screen.findByText("Kategoriya yo'q")
    const add = screen.getByRole('button', { name: "Qo'shish" })
    expect(add).toBeDisabled()
    await userEvent.type(screen.getByLabelText('Yangi kategoriya'), '  Legal ')
    expect(add).toBeEnabled()
    await userEvent.click(add)
    await waitFor(() => expect(calls.find((c) => c.key === 'POST /admin/categories')?.body).toEqual({ name: 'Legal' }))
    await waitFor(() => expect(screen.getByLabelText('Yangi kategoriya')).toHaveValue(''))
  })

  it('shows a duplicate error from the backend', async () => {
    mockApi({
      'GET /categories': () => [],
      'POST /admin/categories': () => ({ status: 409, body: { code: 'conflict', detail: 'Bunday kategoriya mavjud' } }),
    })
    renderWithProviders(<CategoriesPage />)
    await screen.findByText("Kategoriya yo'q")
    await userEvent.type(screen.getByLabelText('Yangi kategoriya'), 'Design')
    await userEvent.click(screen.getByRole('button', { name: "Qo'shish" }))
    expect(await screen.findByRole('alert')).toHaveTextContent('Bunday kategoriya mavjud')
  })

  it('deletes a category', async () => {
    const { calls } = mockApi({
      'GET /categories': () => [{ id: 2, name: 'Design' }],
      'DELETE /admin/categories/2': () => ({ status: 204 }),
    })
    renderWithProviders(<CategoriesPage />)
    await screen.findByText('Design')
    await userEvent.click(screen.getByRole('button', { name: "Design kategoriyasini o'chirish" }))
    await waitFor(() => expect(calls.some((c) => c.key === 'DELETE /admin/categories/2')).toBe(true))
  })
})
