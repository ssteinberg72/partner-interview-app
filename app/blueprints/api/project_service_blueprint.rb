module Api
  class ProjectServiceBlueprint < Blueprinter::Base
    identifier :id

    fields :status, :position, :started_at, :completed_at, :created_at, :updated_at
  end
end
