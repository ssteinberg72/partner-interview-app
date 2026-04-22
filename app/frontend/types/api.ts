export type Project = {
  id: number
  name: string
  client_name: string
  status: string
  created_at: string
  updated_at: string
  project_services?: ProjectService[]
}

export type ServiceType = {
  id: number
  name: string
  code: string
  description?: string | null
  active: boolean
}

export type ProjectService = {
  id: number
  status: string
  position: number
  started_at: string | null
  completed_at: string | null
  service_type: ServiceType
  project_id?: number
  service_type_id?: number
  project?: Pick<Project, 'id' | 'name' | 'client_name' | 'status'>
  created_at: string
  updated_at: string
}
