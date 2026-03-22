require "rails_helper"

RSpec.describe List, type: :model do
  describe "associations" do
    it "belongs to a user" do
      association = described_class.reflect_on_association(:user)

      expect(association.macro).to eq(:belongs_to)
    end
  end

  describe "validations" do
    it "is valid with a title and a user" do
      user = User.new(
        email: "jane.doe@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = described_class.new(title: "Personal Tasks", user: user)

      expect(list).to be_valid
    end

    it "is invalid without a title" do
      user = User.new(
        email: "jane.doe@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = described_class.new(title: nil, user: user)

      expect(list).not_to be_valid
      expect(list.errors[:title]).to include("can't be blank")
    end
  end
end
