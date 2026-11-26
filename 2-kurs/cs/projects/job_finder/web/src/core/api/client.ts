import { API_URL } from '@/core/config/env'

export class ApiError extends Error {
  readonly status: number
  readonly code?: string

  constructor(message: string, status: number, code?: string) {
    super(message)
    this.name = 'ApiError'
    this.status = status
    this.code = code
  }
}

export interface TokenStorage {
  get(): string | null
  set(token: string): void
  clear(): void
}

const TOKEN_KEY = 'jf_admin_token'

/** localStorage yo'q/bloklangan bo'lsa (private rejim) ham ishlaydi. */
export const localTokenStorage: TokenStorage = {
  get: () => {
    try {
      return localStorage.getItem(TOKEN_KEY)
    } catch {
      return null
    }
  },
  set: (token) => {
    try {
      localStorage.setItem(TOKEN_KEY, token)
    } catch {
      /* e'tiborsiz */
    }
  },
  clear: () => {
    try {
      localStorage.removeItem(TOKEN_KEY)
    } catch {
      /* e'tiborsiz */
    }
  },
}

export interface RequestOptions {
  method?: 'GET' | 'POST' | 'PUT' | 'PATCH' | 'DELETE'
  body?: unknown
  query?: Record<string, string | number | boolean | null | undefined>
  signal?: AbortSignal
}

export interface ApiClientDeps {
  baseUrl: string
  storage: TokenStorage
  fetchFn?: typeof fetch
  onUnauthorized?: () => void
}

function buildUrl(baseUrl: string, path: string, query?: RequestOptions['query']): string {
  const url = new URL(baseUrl.replace(/\/$/, '') + path)
  for (const [key, value] of Object.entries(query ?? {})) {
    if (value !== undefined && value !== null && value !== '') url.searchParams.set(key, String(value))
  }
  return url.toString()
}

async function toApiError(res: Response): Promise<ApiError> {
  let message = 'Kutilmagan xatolik'
  let code: string | undefined
  try {
    const data = await res.json()
    if (typeof data?.detail === 'string') message = data.detail
    else if (Array.isArray(data?.detail) && data.detail[0]?.msg) message = String(data.detail[0].msg)
    code = data?.code
  } catch {
    /* JSON emas */
  }
  return new ApiError(message, res.status, code)
}

export function createApiClient({ baseUrl, storage, fetchFn, onUnauthorized }: ApiClientDeps) {
  async function request<T>(path: string, options: RequestOptions = {}): Promise<T> {
    const doFetch = fetchFn ?? fetch
    const token = storage.get()
    const headers: Record<string, string> = { Accept: 'application/json' }
    if (token) headers.Authorization = `Bearer ${token}`
    if (options.body !== undefined) headers['Content-Type'] = 'application/json'

    let res: Response
    try {
      res = await doFetch(buildUrl(baseUrl, path, options.query), {
        method: options.method ?? 'GET',
        headers,
        body: options.body === undefined ? undefined : JSON.stringify(options.body),
        signal: options.signal,
      })
    } catch (error) {
      if ((error as Error).name === 'AbortError') throw error
      throw new ApiError("Server bilan aloqa yo'q", 0, 'network_error')
    }

    if (!res.ok) {
      const error = await toApiError(res)
      if (res.status === 401 && !path.startsWith('/auth/')) {
        storage.clear()
        onUnauthorized?.()
      }
      throw error
    }
    return res.status === 204 ? (undefined as T) : ((await res.json()) as T)
  }

  return { request, storage }
}

export type ApiClient = ReturnType<typeof createApiClient>

let unauthorizedListener: (() => void) | undefined
export const setUnauthorizedListener = (fn: (() => void) | undefined) => {
  unauthorizedListener = fn
}

/** Ilova bo'ylab yagona klient. */
export const apiClient: ApiClient = createApiClient({
  baseUrl: API_URL,
  storage: localTokenStorage,
  onUnauthorized: () => unauthorizedListener?.(),
})

export const api = apiClient.request
