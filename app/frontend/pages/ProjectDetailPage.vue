<script setup lang="ts">
import { computed, onMounted, ref, watch } from 'vue'
import { useRoute } from 'vue-router'
import { fetchProject, previewProjectReport } from '../api/projects'
import { useAsyncTask } from '../composables/useAsyncTask'
import type { Project, ProjectService } from '../types/api'

const route = useRoute()
const project = ref<Project | null>(null)
const { loading, error, run } = useAsyncTask(fetchProject)
const {
  loading: previewLoading,
  error: previewError,
  run: runPreview,
} = useAsyncTask(previewProjectReport)
const previewTemplate = ref(
  [
    'Project: {{project.name}}',
    'Client: {{project.client_name}}',
    'Service status: {{service.status}}',
  ].join('\n')
)
const previewContent = ref('')
const activePreviewServiceId = ref<number | null>(null)

const hasServices = computed(() => (project.value?.project_services || []).length > 0)

async function loadProject(projectId: string | string[] | undefined) {
  if (!projectId || Array.isArray(projectId)) return
  project.value = await run(projectId)
}

async function previewForService(service: ProjectService) {
  if (!project.value) return

  activePreviewServiceId.value = service.id
  previewContent.value = ''

  const response = await runPreview(project.value.id, {
    template: previewTemplate.value,
    project_service_id: service.id,
  })

  previewContent.value = response?.rendered_text || ''
}

onMounted(() => {
  loadProject(route.params.id)
})

watch(
  () => route.params.id,
  (projectId) => {
    previewContent.value = ''
    activePreviewServiceId.value = null
    loadProject(projectId)
  }
)
</script>

<template>
  <section>
    <p><RouterLink to="/projects">Back to projects</RouterLink></p>

    <p v-if="loading">Loading project...</p>
    <p v-else-if="error" class="error">Could not load project: {{ error.message }}</p>

    <div v-else-if="project">
      <h2>{{ project.name }}</h2>
      <p>{{ project.client_name }}</p>
      <p>Status: {{ project.status }}</p>

      <section class="preview-panel">
        <h3>Report Preview</h3>
        <label class="preview-label" for="preview-template">Template</label>
        <textarea
          id="preview-template"
          v-model="previewTemplate"
          class="preview-template"
          rows="5"
        />
        <p class="preview-help">Choose a service below to render this draft without saving it.</p>
        <p v-if="!hasServices" class="preview-empty">Add a project service to generate a preview.</p>
        <p v-else-if="previewLoading">
          Rendering preview for service #{{ activePreviewServiceId }}...
        </p>
        <p v-else-if="previewError" class="error">
          Could not render preview: {{ previewError.message }}
        </p>
        <pre v-else-if="previewContent" class="preview-output">{{ previewContent }}</pre>
      </section>

      <h3>Project Services</h3>
      <ul class="service-list">
        <li v-for="service in project.project_services || []" :key="service.id">
          <strong>{{ service.service_type?.name }}</strong>
          <span>Code: {{ service.service_type?.code }}</span>
          <small>Status: {{ service.status }}</small>
          <button type="button" class="preview-button" @click="previewForService(service)">
            Preview report
          </button>
        </li>
      </ul>
    </div>
  </section>
</template>

<style scoped>
h2 {
  margin: 0 0 0.4rem;
}

h3 {
  margin: 1.4rem 0 0.8rem;
}

.preview-panel {
  margin: 1.5rem 0;
  display: grid;
  gap: 0.75rem;
}

.preview-label,
.preview-help,
.preview-empty {
  margin: 0;
}

.preview-template,
.preview-output {
  width: 100%;
  box-sizing: border-box;
  padding: 0.75rem;
  border: 1px solid rgba(16, 52, 59, 0.18);
  border-radius: 8px;
  background: rgba(255, 255, 255, 0.8);
  font: inherit;
}

.preview-output {
  margin: 0;
  white-space: pre-wrap;
}

.service-list {
  list-style: none;
  padding: 0;
  margin: 0;
  display: grid;
  gap: 0.7rem;
}

.service-list li {
  display: grid;
  gap: 0.2rem;
  padding: 0.75rem;
  background: rgba(255, 255, 255, 0.65);
  border: 1px solid rgba(16, 52, 59, 0.12);
  border-radius: 8px;
}

.preview-button {
  width: fit-content;
  padding: 0.45rem 0.75rem;
  border: 1px solid rgba(16, 52, 59, 0.2);
  border-radius: 999px;
  background: #10343b;
  color: #fff;
  cursor: pointer;
}

.error {
  color: #a11414;
}
</style>
