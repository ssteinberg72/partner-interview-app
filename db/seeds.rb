service_type_attributes = [
  {
    name: "Phase I ESA",
    code: "PHASE_I_ESA",
    description: "Initial environmental site assessment.",
    active: true
  },
  {
    name: "Debt PCA",
    code: "DEBT_PCA",
    description: "Property condition assessment for debt underwriting.",
    active: true
  },
  {
    name: "Radon Screening",
    code: "RADON_SCREENING",
    description: "Baseline radon testing and reporting.",
    active: true
  },
  {
    name: "Energy Survey",
    code: "ENERGY_SURVEY",
    description: "Energy usage and efficiency review.",
    active: true
  },
  {
    name: "Lead Paint Review",
    code: "LEAD_PAINT_REVIEW",
    description: "Lead paint records review and visual screening.",
    active: true
  },
  {
    name: "Mold Risk Assessment",
    code: "MOLD_RISK_ASSESSMENT",
    description: "Moisture and mold risk assessment.",
    active: true
  }
]

service_types_by_code = service_type_attributes.each_with_object({}) do |attributes, memo|
  service_type = ServiceType.find_or_initialize_by(code: attributes[:code])
  service_type.update!(attributes)
  memo[service_type.code] = service_type
end

project_attributes = [
  {
    key: :maple_grove,
    name: "Maple Grove Apartments Due Diligence",
    client_name: "Acme Capital Partners",
    status: :active
  },
  {
    key: :riverfront_office,
    name: "Riverfront Office Acquisition Review",
    client_name: "North Peak Lending",
    status: :draft
  },
  {
    key: :pine_ridge,
    name: "Pine Ridge Portfolio Compliance Closeout",
    client_name: "Summit Housing Group",
    status: :completed
  }
]

projects_by_key = project_attributes.each_with_object({}) do |attributes, memo|
  project = Project.find_or_initialize_by(
    name: attributes.fetch(:name),
    client_name: attributes.fetch(:client_name)
  )
  project.status = attributes.fetch(:status)
  project.save!
  memo[attributes.fetch(:key)] = project
end

project_service_attributes = [
  {
    project_key: :maple_grove,
    service_type_code: "PHASE_I_ESA",
    status: :completed,
    position: 1,
    started_at: 14.days.ago,
    completed_at: 7.days.ago
  },
  {
    project_key: :maple_grove,
    service_type_code: "DEBT_PCA",
    status: :active,
    position: 2,
    started_at: 3.days.ago,
    completed_at: nil
  },
  {
    project_key: :maple_grove,
    service_type_code: "RADON_SCREENING",
    status: :draft,
    position: 3,
    started_at: nil,
    completed_at: nil
  },
  {
    project_key: :riverfront_office,
    service_type_code: "ENERGY_SURVEY",
    status: :active,
    position: 1,
    started_at: 1.day.ago,
    completed_at: nil
  },
  {
    project_key: :pine_ridge,
    service_type_code: "LEAD_PAINT_REVIEW",
    status: :completed,
    position: 1,
    started_at: 30.days.ago,
    completed_at: 24.days.ago
  },
  {
    project_key: :pine_ridge,
    service_type_code: "MOLD_RISK_ASSESSMENT",
    status: :completed,
    position: 2,
    started_at: 23.days.ago,
    completed_at: 20.days.ago
  }
]

project_service_attributes.each do |attributes|
  project = projects_by_key.fetch(attributes.fetch(:project_key))
  service_type = service_types_by_code.fetch(attributes.fetch(:service_type_code))

  project_service = ProjectService.find_or_initialize_by(
    project:,
    service_type:
  )
  project_service.assign_attributes(
    status: attributes.fetch(:status),
    position: attributes.fetch(:position),
    started_at: attributes.fetch(:started_at),
    completed_at: attributes.fetch(:completed_at)
  )
  project_service.save!
end
