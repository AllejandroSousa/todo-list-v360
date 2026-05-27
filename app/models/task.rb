class Task < ApplicationRecord
  belongs_to :user
  belongs_to :project, optional: true
  has_many :task_labels, dependent: :destroy
  has_many :labels, through: :task_labels

  validates :content, presence: true
end
