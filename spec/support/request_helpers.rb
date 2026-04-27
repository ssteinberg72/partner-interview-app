module RequestHelpers
  def json_body
    JSON.parse(response.body)
  end

  def expect_api_error(code:, status:, message_includes: nil)
    expect(response).to have_http_status(status)

    body = json_body
    expect(body["code"]).to eq(code)
    expect(body["error"]).to be_present
    expect(body["error"]).to include(message_includes) if message_includes

    body
  end
end

RSpec.configure do |config|
  config.include RequestHelpers, type: :request
end
