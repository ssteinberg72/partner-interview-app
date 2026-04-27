require "rails_helper"

RSpec.describe "Api::ProjectServices", type: :request do
  describe "POST /api/projects/:project_id/project_services" do
    it "returns the created project service with expected response shape" do
      project = create(:project)
      service_type = create(:service_type, code: "SOIL_TEST")

      post "/api/projects/#{project.id}/project_services", params: {
        project_service: {
          service_type_id: service_type.id
        }
      }, as: :json

      expect(response).to have_http_status(:created)

      body = json_body
      expect(body).to include(
        "project_id" => project.id,
        "service_type_id" => service_type.id,
        "status" => "draft",
        "position" => 1
      )
      expect(body["id"]).to be_present
      expect(body["created_at"]).to be_present
      expect(body["updated_at"]).to be_present
      expect(body["service_type"]).to include(
        "id" => service_type.id,
        "name" => service_type.name,
        "code" => "SOIL_TEST",
        "active" => true
      )
    end

    it "returns a shared error payload when required params are missing" do
      project = create(:project)

      post "/api/projects/#{project.id}/project_services", params: {}, as: :json

      body = expect_api_error(
        code: "bad_request",
        status: :bad_request,
        message_includes: "param is missing"
      )
    end
  end

  describe "PATCH /api/project_services/:id" do
    it "supports create + update flow through the API" do
      project = create(:project)
      service_type = create(:service_type, code: "ASBESTOS_SCREEN")

      post "/api/projects/#{project.id}/project_services", params: {
        project_service: {
          service_type_id: service_type.id
        }
      }, as: :json
      created = json_body

      patch "/api/project_services/#{created.fetch("id")}", params: {
        project_service: {
          status: "completed",
          started_at: "2026-01-10T08:00:00Z",
          completed_at: "2026-01-11T09:30:00Z"
        }
      }, as: :json

      expect(response).to have_http_status(:ok)
      body = json_body

      expect(body).to include(
        "id" => created.fetch("id"),
        "project_id" => project.id,
        "service_type_id" => service_type.id,
        "status" => "completed"
      )
      expect(body["started_at"]).to eq("2026-01-10T08:00:00.000Z")
      expect(body["completed_at"]).to eq("2026-01-11T09:30:00.000Z")
      expect(body["service_type"]).to include(
        "id" => service_type.id,
        "code" => "ASBESTOS_SCREEN"
      )
    end

    it "returns validation_error payload when update params are invalid" do
      project_service = create(:project_service)

      patch "/api/project_services/#{project_service.id}", params: {
        project_service: {
          status: "not_a_real_status"
        }
      }, as: :json

      body = expect_api_error(code: "validation_error", status: 422)

      expect(body["errors"].first).to include("is not a valid status")
      expect(body["details"]).to include("status")
    end
  end
end
