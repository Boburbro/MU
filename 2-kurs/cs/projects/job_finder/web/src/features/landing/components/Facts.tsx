import { facts } from '../data'
import { FactItem } from './FactItem'

export function Facts() {
  return (
    <section id="facts" className="mx-auto max-w-6xl scroll-mt-20 px-4 py-20 sm:px-6">
      <h2 className="sr-only">Raqamlarda</h2>
      <div className="grid grid-cols-2 gap-8 lg:grid-cols-4">
        {facts.map((fact) => (
          <FactItem key={fact.label} {...fact} />
        ))}
      </div>
    </section>
  )
}
