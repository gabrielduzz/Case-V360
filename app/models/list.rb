require "csv"

class List < ApplicationRecord
  belongs_to :user

  has_many :items, dependent: :destroy

  validates :title, presence: true

  def to_csv
    bom = "\xEF\xBB\xBF"

    csv_data = CSV.generate(col_sep: ";") do |csv|
      csv << [ "ID", "Descrição", "Categoria", "Concluída?", "Criada em" ]

      items.find_each do |item|
        csv << [
          item.id,
          item.description,
          item.category,
          item.completed ? "Sim" : "Não",
          item.created_at.strftime("%d/%m/%Y %H:%M")
        ]
      end
    end

    bom + csv_data
  end
end
