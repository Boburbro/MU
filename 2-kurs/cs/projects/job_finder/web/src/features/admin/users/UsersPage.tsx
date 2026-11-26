import { useState } from 'react'
import { Card } from '@/core/ui/Card'
import { Input } from '@/core/ui/Input'
import { Pagination } from '@/core/ui/Pagination'
import { Spinner } from '@/core/ui/Spinner'
import { useDebouncedValue } from '@/core/utils/useDebouncedValue'
import { USERS_PAGE_SIZE, useSetUserActive, useUsers } from './api'
import { UsersTable } from './UsersTable'

export function UsersPage() {
  const [search, setSearch] = useState('')
  const [offset, setOffset] = useState(0)
  const debounced = useDebouncedValue(search)
  const { data, isPending, error } = useUsers(debounced, offset)
  const setActive = useSetUserActive()

  return (
    <section className="space-y-6">
      <header className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <h1 className="text-2xl font-extrabold">Foydalanuvchilar</h1>
          <p className="text-sm text-slate-500 dark:text-slate-400">Bloklash va blokdan chiqarish</p>
        </div>
        <div className="w-full sm:w-72">
          <Input
            label="Qidirish"
            placeholder="username..."
            value={search}
            onChange={(e) => {
              setSearch(e.target.value)
              setOffset(0)
            }}
          />
        </div>
      </header>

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
        {data && (
          <>
            <UsersTable
              users={data}
              busyId={setActive.isPending ? (setActive.variables?.id ?? null) : null}
              onToggle={(user) => setActive.mutate({ id: user.id, isActive: !user.is_active })}
            />
            {/* Backend'da total yo'q: to'liq sahifa kelsa "keyingi" mavjud deb hisoblaymiz */}
            <Pagination
              offset={offset}
              limit={USERS_PAGE_SIZE}
              total={data.length === USERS_PAGE_SIZE ? offset + USERS_PAGE_SIZE + 1 : offset + data.length}
              onChange={setOffset}
            />
          </>
        )}
        {setActive.error && (
          <p role="alert" className="px-6 pb-4 text-sm text-rose-600">
            {setActive.error.message}
          </p>
        )}
      </Card>
    </section>
  )
}
