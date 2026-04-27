require "rails_helper"

RSpec.describe "Api::Projects", type: :request do
  describe "GET /api/projects" do
    it "returns a lightweight project list" do
      project = create(:project, name: "Q2 Security Review", client_name: "Acme Co", status: :draft)

      get "/api/projects"

      expect(response).to have_http_status(:ok)
      body = JSON.parse(response.body)

      expect(body).to be_an(Array)
      expect(body.size).to eq(1)

      first = body.first
      expect(first).to include(
        "id" => project.id,
        "name" => "Q2 Security Review",
        "client_name" => "Acme Co",
        "status" => "draft"
      )
      expect(first["created_at"]).to be_present
      expect(first["updated_at"]).to be_present
    end
  end

  describe "GET /api/projects/:id" do
    it "returns project details with nested project services and service type" do
      project = create(:project, name: "Q2 Security Review", client_name: "Acme Co", status: :draft)
      service_type = create(:service_type, name: "Backup Review", code: "backup_review", active: true)
      project_service = create(
        :project_service,
        project:,
        service_type:,
        status: :draft,
        position: 1,
        started_at: nil,
        completed_at: nil
      )

      get "/api/projects/#{project.id}"

      expect(response).to have_http_status(:ok)
      body = JSON.parse(response.body)

      expect(body).to include(
        "id" => project.id,
        "name" => "Q2 Security Review",
        "client_name" => "Acme Co",
        "status" => "draft"
      )

      expect(body["project_services"]).to be_an(Array)
      expect(body["project_services"].size).to eq(1)
      item = body["project_services"].first

      expect(item).to include(
        "id" => project_service.id,
        "status" => "draft",
        "position" => 1,
        "started_at" => nil,
        "completed_at" => nil
      )
      expect(item["service_type"]).to include(
        "id" => service_type.id,
        "name" => "Backup Review",
        "code" => "backup_review",
        "active" => true
      )
      expect(body["created_at"]).to be_present
      expect(body["updated_at"]).to be_present
    end
  end

  describe "POST /api/projects/:id/report_preview" do
    it "renders a preview without persisting changes" do
      project = create(:project, name: "Q2 Security Review", client_name: "Acme Co", status: :draft)
      service = create(:project_service, project:, status: :completed)
      original_project_updated_at = project.updated_at
      original_service_updated_at = service.updated_at

      expect do
        post "/api/projects/#{project.id}/report_preview", params: {
          template: "Project {{project.name}} for {{project.client_name}} is {{service.status}}.",
          project_service_id: service.id
        }, as: :json
      end.not_to change(ProjectService, :count)

      expect(response).to have_http_status(:ok)
      expect(response.body).to eq("Project Q2 Security Review for Acme Co is completed.")
      expect(project.reload.updated_at).to eq(original_project_updated_at)
      expect(service.reload.updated_at).to eq(original_service_updated_at)
    end

    it "returns a bad request when the template is blank" do
      project = create(:project)
      service = create(:project_service, project:)

      post "/api/projects/#{project.id}/report_preview", params: {
        template: "",
        project_service_id: service.id
      }, as: :json

      expect(response).to have_http_status(:bad_request)
      expect(JSON.parse(response.body)).to include(
        "code" => "bad_request",
        "error" => "template is required"
      )
    end

    it "returns a bad request when the template is not a string" do
      project = create(:project)
      service = create(:project_service, project:)

      post "/api/projects/#{project.id}/report_preview", params: {
        template: { body: "not allowed" },
        project_service_id: service.id
      }, as: :json

      expect(response).to have_http_status(:bad_request)
      expect(JSON.parse(response.body)).to include(
        "code" => "bad_request",
        "error" => "template must be a string"
      )
    end

    it "returns a bad request when project_service_id is missing" do
      project = create(:project)

      post "/api/projects/#{project.id}/report_preview", params: {
        template: "Project {{project.name}}"
      }, as: :json

      expect(response).to have_http_status(:bad_request)
      expect(JSON.parse(response.body)).to include(
        "code" => "bad_request",
        "error" => "project_service_id is required"
      )
    end

    it "returns a bad request when project_service_id does not belong to the project" do
      project = create(:project)
      other_project = create(:project)
      service = create(:project_service, project: other_project)

      post "/api/projects/#{project.id}/report_preview", params: {
        template: "Project {{project.name}}",
        project_service_id: service.id
      }, as: :json

      expect(response).to have_http_status(:bad_request)
      expect(JSON.parse(response.body)).to include(
        "code" => "bad_request",
        "error" => "project_service_id is invalid for this project"
      )
    end
  end
end
