import { describe, expect, it } from 'vitest'
import { useAsyncTask } from '../composables/useAsyncTask'

describe('useAsyncTask', () => {
  it('tracks loading and exposes task errors', async () => {
    const expectedError = new Error('boom')
    const { loading, error, run } = useAsyncTask(async () => {
      throw expectedError
    })

    expect(loading.value).toBe(false)
    expect(error.value).toBe(null)

    const result = await run()

    expect(result).toBe(null)
    expect(loading.value).toBe(false)
    expect(error.value).toBe(expectedError)
  })
})
