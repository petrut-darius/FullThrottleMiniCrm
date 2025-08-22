class Contact < ApplicationRecord
  belongs_to :company
  has_many :deals, dependent: :destroy
  belongs_to :user

  validates :first_name, presence: true, length: { maximum: 15 }
  validates :last_name, presence: true, length: { maximum: 30 }
  validates :email, presence: true, length: { in: 5..40 }, uniqueness: true
  validates :phone, length: { in: 6..16 }
  validates :role, presence: true, length: { maximum: 25 }
end
