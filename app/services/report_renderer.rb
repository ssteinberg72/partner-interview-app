class ReportRenderer
  class Error < StandardError; end

  VARIABLE_PATTERN = /\{\{\s*([a-z0-9_.]+)\s*\}\}/i

  def self.call(project:, service:, template:)
    new(project:, service:, template:).call
  end

  def initialize(project:, service:, template:)
    @project = project
    @service = service
    @template = template
  end

  def call
    template.to_s.gsub(VARIABLE_PATTERN) do |_match|
      value_for(Regexp.last_match(1))
    end
  end

  attr_reader :project, :service, :template

  private

  def value_for(token)
    value = TOKEN_RESOLVERS[token]&.call(self)
    value.nil? ? "" : value.to_s
  end

  TOKEN_RESOLVERS = {
    "project.name" => ->(renderer) { renderer.project.name },
    "project.client_name" => ->(renderer) { renderer.project.client_name },
    "service.status" => ->(renderer) { renderer.service.status }
  }.freeze
end
