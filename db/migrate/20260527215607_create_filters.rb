class CreateFilters < ActiveRecord::Migration[8.1]
  def change
    create_table :filters do |t|
      t.string :name
      t.string :color
      t.string :query
      t.boolean :is_favorite
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
