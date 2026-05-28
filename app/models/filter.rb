class Filter < ApplicationRecord
  belongs_to :user

  validates :name, presence: true, length: { maximum: 60 }
  validates :query, presence: true, length: { maximum: 1024 }
  validates :color, presence: true
end
