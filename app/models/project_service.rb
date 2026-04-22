class ProjectService < ApplicationRecord
  enum :status, { draft: 0, active: 1, completed: 2, cancelled: 3 }

  belongs_to :project
  belongs_to :service_type
end
