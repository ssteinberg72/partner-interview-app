module Api
  class ProjectsController < ApplicationController
    def index
      projects = Project.order(created_at: :desc)

      render json: Api::ProjectBlueprint.render_as_hash(projects)
    end

    def show
      project = Project.find(params[:id])
      project_services = project.project_services.includes(:service_type).order(:position, :id)

      render json: Api::ProjectBlueprint.render_as_hash(project).merge(
        project_services: project_services.map do |project_service|
          compact_service_type = Api::ServiceTypeBlueprint
            .render_as_hash(project_service.service_type)
            .slice(:id, :name, :code, :active)

          Api::ProjectServiceBlueprint.render_as_hash(project_service).merge(
            service_type: compact_service_type
          )
        end
      )
    end

    def report_preview
      project = Project.find(params[:id])
      template = preview_template

      unless template.is_a?(String)
        return render_error(
          code: "bad_request",
          message: "template must be a string",
          status: :bad_request
        )
      end

      if template.blank?
        return render_error(
          code: "bad_request",
          message: "template is required",
          status: :bad_request
        )
      end

      service_id = params[:project_service_id]

      if service_id.blank?
        return render_error(
          code: "bad_request",
          message: "project_service_id is required",
          status: :bad_request
        )
      end

      service = project.project_services.find_by(id: service_id)

      if service.nil?
        return render_error(
          code: "bad_request",
          message: "project_service_id is invalid for this project",
          status: :bad_request
        )
      end

      rendered_text = ReportRenderer.call(
        project: project,
        service: service,
        template: template
      )

      render plain: rendered_text, content_type: 'text/plain'
    end

    private

    def preview_template
      params[:template]
    end
  end
end
