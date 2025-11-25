class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :task, counter_cache: true

  validates :content, presence: true, length: {minimum: 1, maximum:1000}

end
