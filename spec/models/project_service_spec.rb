require "rails_helper"

RSpec.describe ProjectService, type: :model do
  describe "status enum" do
    it "defines the expected states" do
      expect(described_class.statuses).to eq(
        "draft" => 0,
        "active" => 1,
        "completed" => 2,
        "cancelled" => 3
      )
    end
  end
end
