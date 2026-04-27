FactoryBot.define do
  factory :project_service do
    association :project
    association :service_type
    status { :draft }
    position { 0 }
    started_at { nil }
    completed_at { nil }
  end
end
