class Deal < ApplicationRecord
  belongs_to :company
  belongs_to :contact
  belongs_to :user

  validates :title, presence: true, length: { maximum: 20 }
  validates :amount, numericality: { greater_than_or_equal_to: 0 }
  validates :status, presence: true
  validates :description, length: { in: 10..50 }
  enum :status, [ :lost, :won, :open ]
end
