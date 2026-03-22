FactoryBot.define do
  factory :item do
    description { "MyString" }
    completed { false }
    list { nil }
  end
end
