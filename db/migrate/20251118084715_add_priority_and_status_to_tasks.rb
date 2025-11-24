class AddPriorityAndStatusToTasks < ActiveRecord::Migration[8.0]
  def change
    add_column :tasks, :priority, :integer
    add_column :tasks, :status, :integer
  end
end
