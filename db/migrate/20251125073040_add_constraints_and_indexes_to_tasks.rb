class AddConstraintsAndIndexesToTasks < ActiveRecord::Migration[8.0]
  def change
    change_column_null :tasks, :title, false
    change_column_null :tasks, :due_date, false


    change_column_default :tasks, :priority_level, from: nil, to: 0
    change_column_null :tasks, :priority_level, false

    change_column_default :tasks, :status, from: nil, to: 0
    change_column_null :tasks, :status, false


    add_index :tasks, :status
    add_index :tasks, :priority_level
    add_index :tasks, :due_date
  end
end
