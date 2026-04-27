FactoryBot.define do
  factory :service_type do
    sequence(:name) { |n| "Service Type #{n}" }
    sequence(:code) { |n| "SERVICE_#{n}" }
    description { "Service description" }
    active { true }
  end
end
