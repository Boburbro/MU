import { render, screen } from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { Badge } from './Badge'
import { Button } from './Button'
import { ConfirmDialog } from './ConfirmDialog'
import { EmptyState } from './EmptyState'
import { Input } from './Input'
import { Pagination } from './Pagination'

describe('Button', () => {
  it('fires onClick', async () => {
    const onClick = vi.fn()
    render(<Button onClick={onClick}>Saqlash</Button>)
    await userEvent.click(screen.getByRole('button', { name: 'Saqlash' }))
    expect(onClick).toHaveBeenCalledOnce()
  })

  it('is disabled and shows spinner while loading', async () => {
    const onClick = vi.fn()
    render(<Button loading onClick={onClick}>Saqlash</Button>)
    const button = screen.getByRole('button')
    expect(button).toBeDisabled()
    expect(screen.getByRole('status')).toBeInTheDocument()
    await userEvent.click(button)
    expect(onClick).not.toHaveBeenCalled()
  })
})

describe('Input', () => {
  it('links label and shows error accessibly', () => {
    render(<Input label="Username" error="Majburiy" />)
    const input = screen.getByLabelText('Username')
    expect(input).toHaveAttribute('aria-invalid', 'true')
    expect(screen.getByText('Majburiy')).toBeInTheDocument()
  })
})

describe('Pagination', () => {
  it('renders nothing when everything fits on one page', () => {
    const { container } = render(<Pagination offset={0} limit={20} total={5} onChange={() => {}} />)
    expect(container).toBeEmptyDOMElement()
  })

  it('navigates and disables edges', async () => {
    const onChange = vi.fn()
    const { rerender } = render(<Pagination offset={0} limit={20} total={45} onChange={onChange} />)
    expect(screen.getByRole('button', { name: 'Oldingi' })).toBeDisabled()
    expect(screen.getByText(/1 \/ 3/)).toBeInTheDocument()
    await userEvent.click(screen.getByRole('button', { name: 'Keyingi' }))
    expect(onChange).toHaveBeenCalledWith(20)

    rerender(<Pagination offset={40} limit={20} total={45} onChange={onChange} />)
    expect(screen.getByRole('button', { name: 'Keyingi' })).toBeDisabled()
    await userEvent.click(screen.getByRole('button', { name: 'Oldingi' }))
    expect(onChange).toHaveBeenLastCalledWith(20)
  })
})

describe('ConfirmDialog', () => {
  it('is hidden when closed', () => {
    render(<ConfirmDialog open={false} title="T" message="M" onConfirm={() => {}} onCancel={() => {}} />)
    expect(screen.queryByRole('dialog')).not.toBeInTheDocument()
  })

  it('confirms and cancels', async () => {
    const onConfirm = vi.fn()
    const onCancel = vi.fn()
    render(<ConfirmDialog open title="O'chirish" message="Aniqmi?" confirmLabel="Ha" onConfirm={onConfirm} onCancel={onCancel} />)
    expect(screen.getByRole('dialog', { name: "O'chirish" })).toBeInTheDocument()
    await userEvent.click(screen.getByRole('button', { name: 'Ha' }))
    await userEvent.click(screen.getByRole('button', { name: 'Bekor qilish' }))
    expect(onConfirm).toHaveBeenCalledOnce()
    expect(onCancel).toHaveBeenCalledOnce()
  })
})

describe('Badge and EmptyState', () => {
  it('render content', () => {
    render(
      <>
        <Badge tone="green">Faol</Badge>
        <EmptyState title="Bo'sh">Hech narsa yo'q</EmptyState>
      </>,
    )
    expect(screen.getByText('Faol')).toBeInTheDocument()
    expect(screen.getByText("Bo'sh")).toBeInTheDocument()
    expect(screen.getByText("Hech narsa yo'q")).toBeInTheDocument()
  })
})
