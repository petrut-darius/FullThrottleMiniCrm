class Company < ApplicationRecord
  belongs_to :user

  validates :name, presence: true, length: { in: 3..25 }
  validates :industry, length: { in: 5..30 }
  validates :website, length: { in: 10...40 }
  validates :address, length: { in: 10...50 }
  has_many :contacts, dependent: :destroy
  has_many :deals, dependent: :destroy
end
