class AddTitleAndDueDateToItems < ActiveRecord::Migration[8.1]
  def change
    add_column :items, :title, :string
    add_column :items, :due_date, :datetime
  end
end
