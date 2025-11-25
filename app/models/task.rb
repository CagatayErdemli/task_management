class Task < ApplicationRecord
  belongs_to :user
  belongs_to :category
  has_many :comments, dependent: :destroy

  enum :priority_level, { low: 0, medium: 1, high: 2 }
  enum :status, { todo: 0, in_progress: 1, completed: 2, expired: 3 }

  validates :title, presence: true, length: { minimum: 3, maximum: 200 }
  validates :description, length: { maximum: 2000 }
  validates :due_date, presence: true

  before_save :set_completed_at

  scope :ordered_by_due_date, -> { order(due_date: :asc) }
  scope :ordered_by_priority, -> { order(priority: :desc) }
  scope :recent, -> { order(created_at: :desc) }
  scope :by_category, ->(category_id) { where(category_id: category_id) if category_id.present? }
  scope :by_status, ->(status) { where(status: status) if status.present? }
  scope :by_priority, ->(priority) { where(priority: priority) if priority.present? }
  scope :overdue, -> { where('due_date < ? AND status != ?', Time.current, statuses[:completed]) }

  private

  def set_completed_at
  if completed? && completed_at.nil?
    self.completed_at = Time.current
  elsif !completed?
    self.completed_at = nil
  end
  end
end
