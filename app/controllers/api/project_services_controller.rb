module Api
  class ProjectServicesController < ApplicationController
    def show
      project_service = ProjectService.includes(:project, :service_type).find(params[:id])

      render json: Api::ProjectServiceBlueprint.render_as_hash(project_service).merge(
        project: Api::ProjectBlueprint
          .render_as_hash(project_service.project)
          .slice(:id, :name, :client_name, :status),
        service_type: Api::ServiceTypeBlueprint.render_as_hash(project_service.service_type)
      )
    end

    def create
      project = Project.find(params[:project_id])
      project_service = project.project_services.new(project_service_params)
      project_service.position = next_position_for(project)

      if project_service.save
        render json: project_service_payload(project_service.id), status: :created
      else
        render_model_errors(project_service)
      end
    end

    def update
      project_service = ProjectService.find(params[:id])

      if project_service.update(project_service_update_params)
        render json: project_service_payload(project_service.id)
      else
        render_model_errors(project_service)
      end
    rescue ArgumentError => error
      render_error(
        code: "validation_error",
        message: "Validation failed",
        status: :unprocessable_content,
        details: { status: [ error.message ] },
        errors: [ error.message ]
      )
    end

    private

    def project_service_params
      params.require(:project_service).permit(:service_type_id)
    end

    def project_service_update_params
      params.require(:project_service).permit(:status, :position, :started_at, :completed_at)
    end

    def next_position_for(project)
      project.project_services.maximum(:position).to_i + 1
    end

    def project_service_payload(id)
      project_service = ProjectService.includes(:service_type).find(id)

      Api::ProjectServiceBlueprint.render_as_hash(project_service).merge(
        project_id: project_service.project_id,
        service_type_id: project_service.service_type_id,
        service_type: Api::ServiceTypeBlueprint.render_as_hash(project_service.service_type)
      )
    end
  end
end
