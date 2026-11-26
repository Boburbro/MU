import { ApiError, createApiClient, type TokenStorage } from './client'

function memoryStorage(initial: string | null = null): TokenStorage & { token: string | null } {
  const s = {
    token: initial,
    get: () => s.token,
    set: (t: string) => { s.token = t },
    clear: () => { s.token = null },
  }
  return s
}

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { 'Content-Type': 'application/json' } })

describe('api client', () => {
  it('sends bearer token and json body', async () => {
    const fetchFn = vi.fn().mockResolvedValue(json({ ok: true }))
    const { request } = createApiClient({ baseUrl: 'http://x/api/v1/', storage: memoryStorage('tok'), fetchFn })
    await request('/admin/stats', { method: 'POST', body: { a: 1 } })
    const [url, init] = fetchFn.mock.calls[0]
    expect(url).toBe('http://x/api/v1/admin/stats')
    expect(init.headers.Authorization).toBe('Bearer tok')
    expect(init.headers['Content-Type']).toBe('application/json')
    expect(init.body).toBe('{"a":1}')
  })

  it('omits auth header without token and skips empty query values', async () => {
    const fetchFn = vi.fn().mockResolvedValue(json([]))
    const { request } = createApiClient({ baseUrl: 'http://x/api/v1', storage: memoryStorage(), fetchFn })
    await request('/admin/users', { query: { search: '', offset: 0, status: undefined, limit: 20 } })
    const [url, init] = fetchFn.mock.calls[0]
    expect(url).toBe('http://x/api/v1/admin/users?offset=0&limit=20')
    expect(init.headers.Authorization).toBeUndefined()
  })

  it('returns undefined for 204', async () => {
    const fetchFn = vi.fn().mockResolvedValue(new Response(null, { status: 204 }))
    const { request } = createApiClient({ baseUrl: 'http://x', storage: memoryStorage(), fetchFn })
    expect(await request('/admin/jobs/1', { method: 'DELETE' })).toBeUndefined()
  })

  it('maps backend error detail', async () => {
    const fetchFn = vi.fn().mockResolvedValue(json({ code: 'conflict', detail: 'Bu username band' }, 409))
    const { request } = createApiClient({ baseUrl: 'http://x', storage: memoryStorage(), fetchFn })
    await expect(request('/x')).rejects.toMatchObject({ message: 'Bu username band', status: 409, code: 'conflict' })
  })

  it('maps FastAPI validation errors', async () => {
    const fetchFn = vi.fn().mockResolvedValue(json({ detail: [{ msg: 'Field required' }] }, 422))
    const { request } = createApiClient({ baseUrl: 'http://x', storage: memoryStorage(), fetchFn })
    await expect(request('/x')).rejects.toMatchObject({ message: 'Field required', status: 422 })
  })

  it('network failure becomes ApiError(0)', async () => {
    const fetchFn = vi.fn().mockRejectedValue(new TypeError('failed'))
    const { request } = createApiClient({ baseUrl: 'http://x', storage: memoryStorage(), fetchFn })
    const err = (await request('/x').catch((e: unknown) => e)) as ApiError
    expect(err).toBeInstanceOf(ApiError)
    expect(err.status).toBe(0)
  })

  it('401 clears token and notifies, except for /auth/ calls', async () => {
    const storage = memoryStorage('tok')
    const onUnauthorized = vi.fn()
    const fetchFn = vi.fn().mockResolvedValue(json({ detail: 'no' }, 401))
    const { request } = createApiClient({ baseUrl: 'http://x', storage, fetchFn, onUnauthorized })

    await request('/auth/login', { method: 'POST', body: {} }).catch(() => {})
    expect(onUnauthorized).not.toHaveBeenCalled()
    expect(storage.token).toBe('tok')

    await request('/admin/stats').catch(() => {})
    expect(onUnauthorized).toHaveBeenCalledOnce()
    expect(storage.token).toBeNull()
  })
})
