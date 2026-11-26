import { NavLink } from 'react-router-dom'
import { cn } from '@/core/utils/cn'
import { adminNavItems } from './navItems'

interface Props {
  username: string
  onNavigate?: () => void
  onLogout: () => void
}

export function Sidebar({ username, onNavigate, onLogout }: Props) {
  return (
    <div className="flex h-full flex-col gap-6 p-4">
      <div className="flex items-center gap-3 px-2 pt-2">
        <span className="grid size-10 place-items-center rounded-xl bg-brand-500 text-white">💼</span>
        <div>
          <p className="text-sm font-extrabold leading-tight">Job Finder</p>
          <p className="text-xs text-slate-500">Admin panel</p>
        </div>
      </div>

      <nav aria-label="Asosiy" className="flex flex-1 flex-col gap-1">
        {adminNavItems.map((item) => (
          <NavLink
            key={item.to}
            to={item.to}
            end={item.end}
            onClick={onNavigate}
            className={({ isActive }) =>
              cn(
                'flex items-center gap-3 rounded-xl px-3 py-2.5 text-sm font-semibold transition-colors',
                isActive
                  ? 'bg-brand-100 text-brand-700 dark:bg-brand-500/20 dark:text-brand-200'
                  : 'text-slate-600 hover:bg-slate-100 dark:text-slate-300 dark:hover:bg-slate-800',
              )
            }
          >
            <span aria-hidden="true">{item.icon}</span>
            {item.label}
          </NavLink>
        ))}
      </nav>

      <div className="rounded-xl border border-slate-200 p-3 dark:border-slate-700">
        <p className="truncate text-sm font-semibold">@{username}</p>
        <button onClick={onLogout} className="mt-1 text-sm font-semibold text-brand-600 hover:underline">
          Chiqish
        </button>
      </div>
    </div>
  )
}
