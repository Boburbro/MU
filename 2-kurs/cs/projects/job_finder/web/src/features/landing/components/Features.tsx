import { candidateFeatures, employerFeatures } from '../data'
import { FeatureGroup } from './FeatureGroup'

export function Features() {
  return (
    <section id="features" className="mx-auto max-w-6xl scroll-mt-20 px-4 py-20 sm:px-6">
      <div className="mb-12 max-w-2xl">
        <h2 className="text-3xl font-extrabold sm:text-4xl">Ikkala tomon uchun qulay</h2>
        <p className="mt-3 text-slate-600 dark:text-slate-300">
          Bitta mobil ilova: kirgandan keyin rolingizga mos interfeys ochiladi.
        </p>
      </div>
      <div className="grid gap-14 lg:grid-cols-2">
        <FeatureGroup title="Nomzodlar uchun" items={candidateFeatures} />
        <FeatureGroup title="Ish beruvchilar uchun" items={employerFeatures} />
      </div>
    </section>
  )
}
