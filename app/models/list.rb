require "csv"

class List < ApplicationRecord
  belongs_to :user

  has_many :items, -> { order(completed: :asc, created_at: :desc) }, dependent: :destroy

  validates :title, presence: true, length: { maximum: 60 }

  def to_csv
    bom = "\xEF\xBB\xBF"
    CSV.generate(col_sep: ";", headers: true) do |csv|
      csv << [ "Título", "Descrição", "Categoria", "Status", "Data Limite" ]

      items.each do |item|
        status = item.completed? ? "Concluída" : "Pendente"
        data_limite = item.due_date.present? ? item.due_date.strftime("%d/%m/%Y %H:%M") : ""

        csv << [ item.title, item.description, item.category, status, data_limite ]
      end
    end.prepend(bom)
  end
end
