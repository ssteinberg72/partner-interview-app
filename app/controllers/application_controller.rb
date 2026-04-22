class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound do |error|
    render_error(
      code: "not_found",
      message: error.message,
      status: :not_found
    )
  end

  rescue_from ActionController::ParameterMissing do |error|
    render_error(
      code: "bad_request",
      message: error.message,
      status: :bad_request
    )
  end

  private

  def render_model_errors(record, code: "validation_error")
    render_error(
      code:,
      message: "Validation failed",
      status: :unprocessable_content,
      details: record.errors.to_hash(true),
      errors: record.errors.full_messages
    )
  end

  def render_error(code:, message:, status:, details: nil, errors: nil)
    payload = {
      error: message,
      code: code
    }

    payload[:details] = details if details.present?
    payload[:errors] = errors if errors.present?

    render json: payload, status:
  end
end
