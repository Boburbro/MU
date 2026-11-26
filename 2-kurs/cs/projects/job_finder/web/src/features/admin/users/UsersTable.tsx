import { Badge } from '@/core/ui/Badge'
import { Button } from '@/core/ui/Button'
import { EmptyState } from '@/core/ui/EmptyState'
import { formatDate, roleLabel } from '@/core/utils/format'
import type { User } from '@/features/auth/types'

interface Props {
  users: User[]
  busyId: number | null
  onToggle: (user: User) => void
}

export function UsersTable({ users, busyId, onToggle }: Props) {
  if (users.length === 0) return <EmptyState title="Foydalanuvchi topilmadi">Qidiruv so'rovini o'zgartirib ko'ring.</EmptyState>

  return (
    <div className="overflow-x-auto">
      <table className="w-full min-w-[40rem] text-left text-sm">
        <thead className="border-b border-slate-200 text-xs uppercase text-slate-500 dark:border-slate-700">
          <tr>
            <th className="px-4 py-3">Username</th>
            <th className="px-4 py-3">Rol</th>
            <th className="px-4 py-3">Holat</th>
            <th className="px-4 py-3">Ro'yxatdan o'tgan</th>
            <th className="px-4 py-3 text-right">Amal</th>
          </tr>
        </thead>
        <tbody className="divide-y divide-slate-100 dark:divide-slate-700/60">
          {users.map((user) => (
            <tr key={user.id}>
              <td className="px-4 py-3 font-semibold">@{user.username}</td>
              <td className="px-4 py-3">
                <Badge tone={user.role === 'admin' ? 'amber' : 'gray'}>{roleLabel[user.role]}</Badge>
              </td>
              <td className="px-4 py-3">
                <Badge tone={user.is_active ? 'green' : 'brand'}>{user.is_active ? 'Faol' : 'Bloklangan'}</Badge>
              </td>
              <td className="px-4 py-3 text-slate-500">{formatDate(user.created_at)}</td>
              <td className="px-4 py-3 text-right">
                {user.role !== 'admin' && (
                  <Button
                    size="sm"
                    variant={user.is_active ? 'danger' : 'secondary'}
                    loading={busyId === user.id}
                    onClick={() => onToggle(user)}
                  >
                    {user.is_active ? 'Bloklash' : 'Blokdan chiqarish'}
                  </Button>
                )}
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  )
}
