# spec/models/item_spec.rb
require "rails_helper"

RSpec.describe Item, type: :model do
  describe "associations" do
    it "belongs to a list" do
      association = described_class.reflect_on_association(:list)

      expect(association.macro).to eq(:belongs_to)
    end
  end

  describe "validations" do
    it "is valid with a description and a list" do
      user = User.new(
        email: "jane.doe@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.new(title: "Work Tasks", user: user)
      item = described_class.new(description: "Finish quarterly report", list: list, completed: false)

      expect(item).to be_valid
    end

    it "is invalid without a description" do
      user = User.new(
        email: "jane.doe@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.new(title: "Work Tasks", user: user)
      item = described_class.new(description: nil, list: list, completed: false)

      expect(item).not_to be_valid
      expect(item.errors[:description]).to include("can't be blank")
    end
  end
end
