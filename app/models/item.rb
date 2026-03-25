class Item < ApplicationRecord
  belongs_to :list

  validates :description, presence: true, length: { maximum: 255 }
  validates :category, length: { maximum: 30 }, allow_blank: true
end
