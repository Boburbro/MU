import { lazy, Suspense } from 'react'
import { Route, Routes } from 'react-router-dom'
import { Spinner } from '@/core/ui/Spinner'
import { AdminLayout } from '@/features/admin/layout/AdminLayout'
import { CategoriesPage } from '@/features/admin/categories/CategoriesPage'
import { DashboardPage } from '@/features/admin/dashboard/DashboardPage'
import { JobsPage } from '@/features/admin/jobs/JobsPage'
import { UsersPage } from '@/features/admin/users/UsersPage'
import { LoginPage } from '@/features/auth/LoginPage'
import { ProtectedRoute } from '@/features/auth/ProtectedRoute'
import { NotFoundPage } from './NotFoundPage'

// GSAP + Lenis faqat landing chunk'iga tushadi
const LandingPage = lazy(() => import('@/features/landing/LandingPage'))

export function AppRoutes() {
  return (
    <Suspense
      fallback={
        <div className="grid min-h-dvh place-items-center">
          <Spinner />
        </div>
      }
    >
      <Routes>
        <Route path="/" element={<LandingPage />} />
        <Route path="/admin/login" element={<LoginPage />} />
        <Route path="/admin" element={<ProtectedRoute />}>
          <Route element={<AdminLayout />}>
            <Route index element={<DashboardPage />} />
            <Route path="users" element={<UsersPage />} />
            <Route path="jobs" element={<JobsPage />} />
            <Route path="categories" element={<CategoriesPage />} />
          </Route>
        </Route>
        <Route path="*" element={<NotFoundPage />} />
      </Routes>
    </Suspense>
  )
}
