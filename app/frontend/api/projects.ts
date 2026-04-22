import { apiClient } from '../lib/apiClient'
import type { Project } from '../types/api'

export function fetchProjects() {
  return apiClient.get<Project[]>('/api/projects')
}

export function fetchProject(projectId: string | number) {
  return apiClient.get<Project>(`/api/projects/${projectId}`)
}

export function previewProjectReport(
  projectId: string | number,
  payload: { template: string; project_service_id: number }
) {
  return apiClient.post<{ rendered_text: string }>(`/api/projects/${projectId}/report_preview`, payload)
}
