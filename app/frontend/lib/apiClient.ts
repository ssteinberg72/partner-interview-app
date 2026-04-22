type HttpMethod = 'GET' | 'POST' | 'PATCH'

type JsonValue = string | number | boolean | null | JsonValue[] | { [key: string]: JsonValue }

export type ApiError = Error & {
  status: number
  details: unknown
}

type RequestOptions = {
  method?: HttpMethod
  body?: unknown
}

function buildError(message: string, status: number, details: unknown): ApiError {
  const error = new Error(message) as ApiError
  error.status = status
  error.details = details
  return error
}

async function request<T>(path: string, { method = 'GET', body }: RequestOptions = {}): Promise<T> {
  const response = await fetch(path, {
    method,
    headers: {
      'Content-Type': 'application/json',
      Accept: 'application/json',
    },
    body: body ? JSON.stringify(body) : undefined,
  })

  const contentType = response.headers.get('content-type') || ''
  const payload: unknown = contentType.includes('application/json')
    ? await response.json()
    : await response.text()

  if (!response.ok) {
    const payloadObject = payload as { error?: string; errors?: string[] }
    const message = payloadObject?.error || payloadObject?.errors?.join(', ') || `Request failed (${response.status})`
    throw buildError(message, response.status, payload)
  }

  return payload as T
}

export const apiClient = {
  get<T>(path: string): Promise<T> {
    return request<T>(path)
  },
  post<T>(path: string, body: JsonValue): Promise<T> {
    return request<T>(path, { method: 'POST', body })
  },
  patch<T>(path: string, body: JsonValue): Promise<T> {
    return request<T>(path, { method: 'PATCH', body })
  },
}
