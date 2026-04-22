module Api
  class ServiceTypesController < ApplicationController
    def index
      service_types = ServiceType.order(:name)
      service_types = service_types.where(active: true) unless include_inactive?

      render json: Api::ServiceTypeBlueprint.render_as_hash(service_types)
    end

    private

    def include_inactive?
      ActiveModel::Type::Boolean.new.cast(params[:include_inactive])
    end
  end
end
