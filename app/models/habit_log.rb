class HabitLog < ApplicationRecord
  belongs_to :habit

  validates :completed_at, presence: true
end
