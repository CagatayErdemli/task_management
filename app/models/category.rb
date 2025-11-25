class Category < ApplicationRecord
  has_many :tasks, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: true
  validates :name, length: { minimum: 2, maximum: 50 }
  

  scope :ordered, -> { order(name: :asc) }
end
