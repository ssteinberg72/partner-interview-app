import { ref } from 'vue'

type AsyncTask<TArgs extends unknown[], TResult> = (...args: TArgs) => Promise<TResult>

export function useAsyncTask<TArgs extends unknown[], TResult>(task: AsyncTask<TArgs, TResult>) {
  const loading = ref(false)
  const error = ref<Error | null>(null)

  async function run(...args: TArgs): Promise<TResult | null> {
    loading.value = true
    error.value = null

    try {
      return await task(...args)
    } catch (err) {
      error.value = err instanceof Error ? err : new Error('Unknown error')
      return null
    } finally {
      loading.value = false
    }
  }

  return { loading, error, run }
}
