import { Navigate, Outlet, useLocation } from 'react-router-dom'
import { Spinner } from '@/core/ui/Spinner'
import { useAuth } from './AuthContext'

/** Faqat tizimga kirgan administratorlar uchun. */
export function ProtectedRoute() {
  const { user, loading } = useAuth()
  const location = useLocation()

  if (loading) {
    return (
      <div className="grid min-h-dvh place-items-center">
        <Spinner />
      </div>
    )
  }
  if (!user) return <Navigate to="/admin/login" replace state={{ from: location.pathname }} />
  return <Outlet />
}
