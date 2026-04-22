module Api
  class ServiceTypeBlueprint < Blueprinter::Base
    identifier :id

    fields :name, :code, :description, :active
  end
end
