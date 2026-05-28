class AddParentIdToTasks < ActiveRecord::Migration[8.1]
  def change
    add_column :tasks, :parent_id, :bigint
    add_index :tasks, :parent_id
  end
end
