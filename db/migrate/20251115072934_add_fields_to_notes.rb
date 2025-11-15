class AddFieldsToNotes < ActiveRecord::Migration[8.0]
  def change
    add_column :notes, :category, :string
    add_column :notes, :color, :string
  end
end
