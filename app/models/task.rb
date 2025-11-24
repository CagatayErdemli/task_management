class Task < ApplicationRecord
  belongs_to :user
  belongs_to :category
  has_many :comments, dependent: :destroy

  enum :priority_level, { low: 0, medium: 1, high: 2 }
  enum :status, { todo: 0, in_progress: 1, completed: 2 }
end