export interface NavItem {
  to: string
  label: string
  icon: string
  end?: boolean
}

export const adminNavItems: NavItem[] = [
  { to: '/admin', label: 'Dashboard', icon: '📊', end: true },
  { to: '/admin/users', label: 'Foydalanuvchilar', icon: '👥' },
  { to: '/admin/jobs', label: 'Vakansiyalar', icon: '💼' },
  { to: '/admin/categories', label: 'Kategoriyalar', icon: '🏷️' },
]
