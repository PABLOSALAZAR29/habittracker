class Habit < ApplicationRecord
  belongs_to :user

  has_many :habit_logs, dependent: :destroy

  validates :name, presence: true, length: { minimum: 3 }
  validates :frequency, presence: true, inclusion: { in: %w[daily weekly] }
end
