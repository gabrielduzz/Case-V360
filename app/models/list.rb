require "csv"

class List < ApplicationRecord
  belongs_to :user

  has_many :items, dependent: :destroy

  validates :title, presence: true

  def to_csv
    CSV.generate(headers: true) do |csv|
      csv << [ "ID", "Descrição", "Categoria", "Concluída?", "Criada em" ]

      items.find_each do |item|
        csv << [
          item.id,
          item.description,
          item.category,
          item.completed ? "Sim" : "Não",
          item.created_at
        ]
      end
    end
  end
end
