import { useState, type FormEvent } from 'react'
import { Button } from '@/core/ui/Button'
import { Card } from '@/core/ui/Card'
import { EmptyState } from '@/core/ui/EmptyState'
import { Input } from '@/core/ui/Input'
import { Spinner } from '@/core/ui/Spinner'
import { useAddCategory, useCategories, useDeleteCategory } from './api'

export function CategoriesPage() {
  const [name, setName] = useState('')
  const { data, isPending, error } = useCategories()
  const add = useAddCategory()
  const remove = useDeleteCategory()

  function onSubmit(e: FormEvent) {
    e.preventDefault()
    const value = name.trim()
    if (value.length < 2) return
    add.mutate(value, { onSuccess: () => setName('') })
  }

  return (
    <section className="space-y-6">
      <header>
        <h1 className="text-2xl font-extrabold">Kategoriyalar</h1>
        <p className="text-sm text-slate-500 dark:text-slate-400">Vakansiya kategoriyalarini boshqarish</p>
      </header>

      <Card className="p-5">
        <form onSubmit={onSubmit} className="flex flex-wrap items-end gap-3">
          <div className="w-full sm:w-80">
            <Input label="Yangi kategoriya" value={name} onChange={(e) => setName(e.target.value)} placeholder="Masalan: Huquq" />
          </div>
          <Button type="submit" loading={add.isPending} disabled={name.trim().length < 2}>
            Qo'shish
          </Button>
        </form>
        {add.error && (
          <p role="alert" className="mt-3 text-sm text-rose-600">
            {add.error.message}
          </p>
        )}
      </Card>

      <Card>
        {isPending && (
          <div className="grid place-items-center py-16">
            <Spinner />
          </div>
        )}
        {error && (
          <p role="alert" className="p-6 text-sm text-rose-600">
            {error.message}
          </p>
        )}
        {data && data.length === 0 && <EmptyState title="Kategoriya yo'q" />}
        {data && data.length > 0 && (
          <ul className="divide-y divide-slate-100 dark:divide-slate-700/60">
            {data.map((c) => (
              <li key={c.id} className="flex items-center justify-between gap-4 px-5 py-3">
                <span className="font-semibold">{c.name}</span>
                <Button
                  size="sm"
                  variant="secondary"
                  loading={remove.isPending && remove.variables === c.id}
                  onClick={() => remove.mutate(c.id)}
                  aria-label={`${c.name} kategoriyasini o'chirish`}
                >
                  O'chirish
                </Button>
              </li>
            ))}
          </ul>
        )}
      </Card>
    </section>
  )
}
