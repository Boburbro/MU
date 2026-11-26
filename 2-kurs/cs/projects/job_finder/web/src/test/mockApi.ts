import { vi } from 'vitest'

type Handler = (req: { url: URL; body: unknown; method: string }) => { status?: number; body?: unknown } | unknown

/** `fetch`ni "METHOD /path" -> handler jadvali bilan almashtiradi. */
export function mockApi(routes: Record<string, Handler>) {
  const calls: Array<{ key: string; body: unknown; search: string }> = []
  const fn = vi.fn(async (input: RequestInfo | URL, init?: RequestInit) => {
    const url = new URL(String(input))
    const method = init?.method ?? 'GET'
    const path = url.pathname.replace(/^\/api\/v1/, '')
    const key = `${method} ${path}`
    const body = init?.body ? JSON.parse(String(init.body)) : undefined
    calls.push({ key, body, search: url.search })

    const handler = routes[key]
    if (!handler) return new Response(JSON.stringify({ detail: `no mock for ${key}` }), { status: 500 })
    const result = handler({ url, body, method }) as { status?: number; body?: unknown } | undefined
    const status = result && 'status' in (result as object) ? (result.status ?? 200) : 200
    const payload = result && 'body' in (result as object) ? result.body : result
    if (status === 204) return new Response(null, { status })
    return new Response(JSON.stringify(payload ?? {}), { status, headers: { 'Content-Type': 'application/json' } })
  })
  vi.stubGlobal('fetch', fn)
  return { fn, calls }
}
