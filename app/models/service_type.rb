class ServiceType < ApplicationRecord
  has_many :project_services, dependent: :restrict_with_exception
end
