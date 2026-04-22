module Api
  class ProjectBlueprint < Blueprinter::Base
    identifier :id

    fields :name, :client_name, :status, :created_at, :updated_at
  end
end
