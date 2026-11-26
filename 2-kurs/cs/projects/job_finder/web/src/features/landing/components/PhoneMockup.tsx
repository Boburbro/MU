/** Ilova ekranini CSS bilan chizilgan soddalashtirilgan ko'rinishi (rasmsiz). */
export function PhoneMockup() {
  return (
    <div
      aria-hidden="true"
      className="relative mx-auto w-64 rounded-[2.5rem] border-8 border-slate-900 bg-slate-50 p-3 shadow-2xl shadow-brand-500/20 sm:w-72 dark:border-slate-700 dark:bg-slate-900"
    >
      <div className="space-y-3 rounded-[1.7rem] bg-white p-3 dark:bg-slate-800">
        <div className="h-3 w-24 rounded-full bg-slate-200 dark:bg-slate-600" />
        <div className="flex gap-2">
          <div className="h-9 flex-1 rounded-xl bg-slate-100 dark:bg-slate-700" />
          <div className="size-9 rounded-xl bg-brand-500" />
        </div>
        <div className="flex gap-2">
          <span className="rounded-full bg-brand-500 px-3 py-1 text-[10px] font-bold text-white">Barchasi</span>
          <span className="rounded-full border border-slate-200 px-3 py-1 text-[10px] dark:border-slate-600">IT</span>
          <span className="rounded-full border border-slate-200 px-3 py-1 text-[10px] dark:border-slate-600">Design</span>
        </div>
        <div className="rounded-2xl bg-gradient-to-br from-slate-900 to-[#3b1218] p-3 text-white">
          <p className="text-[10px] text-white/60">Acme</p>
          <p className="text-sm font-extrabold">Flutter Developer</p>
          <p className="mt-3 text-sm font-extrabold text-brand-200">$1,200 – $1,800</p>
        </div>
        {[1, 2].map((i) => (
          <div key={i} className="flex items-center gap-3 rounded-2xl border border-slate-200 p-2.5 dark:border-slate-600">
            <span className="grid size-9 place-items-center rounded-xl bg-brand-100 text-xs font-extrabold text-brand-700">A</span>
            <div className="flex-1 space-y-1.5">
              <div className="h-2.5 w-3/4 rounded-full bg-slate-200 dark:bg-slate-600" />
              <div className="h-2 w-1/2 rounded-full bg-slate-100 dark:bg-slate-700" />
            </div>
          </div>
        ))}
      </div>
    </div>
  )
}
