class User < ApplicationRecord
  rolify
  has_secure_password
  after_create :assign_default_role

  has_many :companies
  has_many :contacts
  has_many :deals

  validates :username, presence: true, length: { maximum: 30 }
  validates :password, presence: true
  validates :first_name, presence: true, length: { maximum: 15 }
  validates :last_name, presence: true, length: { maximum: 30 }
  validates :email, presence: true, length: { in: 5..40 }, uniqueness: true
  validates :phone, presence: true, length: { in: 6..16 }

  def assign_default_role
    self.add_role(:simple_user) if self.roles.blank?
  end
end
