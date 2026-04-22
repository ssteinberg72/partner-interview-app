import { flushPromises, mount } from '@vue/test-utils'
import { beforeEach, describe, expect, it, vi } from 'vitest'
import ProjectDetailPage from '../pages/ProjectDetailPage.vue'

const { fetchProject, previewProjectReport } = vi.hoisted(() => ({
  fetchProject: vi.fn(),
  previewProjectReport: vi.fn(),
}))

vi.mock('../api/projects', () => ({
  fetchProject,
  previewProjectReport,
}))

vi.mock('vue-router', () => ({
  useRoute: () => ({
    params: { id: '42' },
  }),
}))

describe('ProjectDetailPage', () => {
  beforeEach(() => {
    fetchProject.mockReset()
    previewProjectReport.mockReset()
  })

  it('loads a project and renders preview content for a service', async () => {
    fetchProject.mockResolvedValue({
      id: 42,
      name: 'Q2 Security Review',
      client_name: 'Acme Co',
      status: 'draft',
      created_at: '2026-04-20T10:00:00Z',
      updated_at: '2026-04-20T10:00:00Z',
      project_services: [
        {
          id: 7,
          status: 'completed',
          position: 1,
          started_at: null,
          completed_at: null,
          created_at: '2026-04-20T10:00:00Z',
          updated_at: '2026-04-20T10:00:00Z',
          service_type: {
            id: 3,
            name: 'Backup Review',
            code: 'backup_review',
            active: true,
          },
        },
      ],
    })
    previewProjectReport.mockResolvedValue({
      rendered_text: 'Project: Q2 Security Review\nClient: Acme Co\nService status: completed',
    })

    const wrapper = mount(ProjectDetailPage, {
      global: {
        stubs: {
          RouterLink: {
            template: '<a><slot /></a>',
          },
        },
      },
    })
    await flushPromises()

    expect(fetchProject).toHaveBeenCalledWith('42')
    expect(wrapper.text()).toContain('Q2 Security Review')

    await wrapper.get('button.preview-button').trigger('click')
    await flushPromises()

    expect(previewProjectReport).toHaveBeenCalledWith(42, {
      template: 'Project: {{project.name}}\nClient: {{project.client_name}}\nService status: {{service.status}}',
      project_service_id: 7,
    })
    expect(wrapper.find('.preview-output').text()).toContain('Service status: completed')
  })

  it('shows a preview error when rendering fails', async () => {
    fetchProject.mockResolvedValue({
      id: 42,
      name: 'Q2 Security Review',
      client_name: 'Acme Co',
      status: 'draft',
      created_at: '2026-04-20T10:00:00Z',
      updated_at: '2026-04-20T10:00:00Z',
      project_services: [
        {
          id: 7,
          status: 'completed',
          position: 1,
          started_at: null,
          completed_at: null,
          created_at: '2026-04-20T10:00:00Z',
          updated_at: '2026-04-20T10:00:00Z',
          service_type: {
            id: 3,
            name: 'Backup Review',
            code: 'backup_review',
            active: true,
          },
        },
      ],
    })
    previewProjectReport.mockRejectedValue(new Error('template is required'))

    const wrapper = mount(ProjectDetailPage, {
      global: {
        stubs: {
          RouterLink: {
            template: '<a><slot /></a>',
          },
        },
      },
    })
    await flushPromises()
    await wrapper.get('button.preview-button').trigger('click')
    await flushPromises()

    expect(wrapper.text()).toContain('Could not render preview: template is required')
    expect(wrapper.find('.preview-output').exists()).toBe(false)
  })
})
