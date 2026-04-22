<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { fetchProjects } from '../api/projects'
import { useAsyncTask } from '../composables/useAsyncTask'
import type { Project } from '../types/api'

const projects = ref<Project[]>([])
const { loading, error, run } = useAsyncTask(fetchProjects)

onMounted(async () => {
  const data = await run()
  projects.value = data || []
})
</script>

<template>
  <section>
    <h2>Projects</h2>

    <p v-if="loading">Loading projects...</p>
    <p v-else-if="error" class="error">Could not load projects: {{ error.message }}</p>

    <ul v-else class="project-list">
      <li v-for="project in projects" :key="project.id">
        <RouterLink :to="`/projects/${project.id}`">
          <strong>{{ project.name }}</strong>
        </RouterLink>
        <span>{{ project.client_name }}</span>
        <small>Status: {{ project.status }}</small>
      </li>
    </ul>
  </section>
</template>

<style scoped>
h2 {
  margin: 0 0 1rem;
}

.project-list {
  display: grid;
  gap: 0.75rem;
  list-style: none;
  padding: 0;
  margin: 0;
}

.project-list li {
  display: grid;
  gap: 0.2rem;
  padding: 0.75rem;
  background: rgba(255, 255, 255, 0.65);
  border: 1px solid rgba(16, 52, 59, 0.12);
  border-radius: 8px;
}

.error {
  color: #a11414;
}
</style>
