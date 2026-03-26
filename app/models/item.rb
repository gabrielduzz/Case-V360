# app/models/item.rb
class Item < ApplicationRecord
  belongs_to :list

  validates :title, presence: true, length: { maximum: 15 }
  validates :description, length: { maximum: 30 }, allow_blank: true
end
