class Project < ApplicationRecord
  enum :status, { draft: 0, active: 1, completed: 2, cancelled: 3 }

  has_many :project_services, dependent: :destroy
  has_many :service_types, through: :project_services
end
