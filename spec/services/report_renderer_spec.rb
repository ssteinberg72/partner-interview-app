require "rails_helper"

RSpec.describe ReportRenderer do
  describe ".call" do
    it "renders supported project and service variables and blanks unknown tokens" do
      project = build(:project, name: "Q2 Security Review", client_name: "Acme Co")
      service = build(:project_service, project:, status: :completed)
      template = <<~TEXT
        Project: {{project.name}}
        Client: {{project.client_name}}
        Service status: {{service.status}}
        Missing: {{service.unknown}}
      TEXT

      rendered = described_class.call(project:, service:, template:)

      expect(rendered).to include("Project: Q2 Security Review")
      expect(rendered).to include("Client: Acme Co")
      expect(rendered).to include("Service status: completed")
      expect(rendered).to include("Missing: ")
    end
  end
end
