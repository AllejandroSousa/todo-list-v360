class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.string :content, null: false
      t.text :description
      t.integer :priority, default: 1
      t.datetime :due_date
      t.datetime :completed_at
      t.references :user, null: false, foreign_key: true
      t.references :project, null: true, foreign_key: true

      t.timestamps
    end
  end
end
