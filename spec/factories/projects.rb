FactoryBot.define do
  factory :project do
    sequence(:name) { |n| "Project #{n}" }
    sequence(:client_name) { |n| "Client #{n}" }
    status { :draft }
  end
end
