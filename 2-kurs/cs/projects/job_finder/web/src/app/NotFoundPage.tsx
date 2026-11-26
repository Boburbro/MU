import { Link } from 'react-router-dom'

export function NotFoundPage() {
  return (
    <main className="grid min-h-dvh place-items-center p-6 text-center">
      <div>
        <p className="text-6xl font-extrabold text-brand-500">404</p>
        <p className="mt-3 text-slate-600 dark:text-slate-300">Sahifa topilmadi</p>
        <Link to="/" className="mt-6 inline-block font-semibold text-brand-600 hover:underline">
          Bosh sahifaga qaytish
        </Link>
      </div>
    </main>
  )
}
