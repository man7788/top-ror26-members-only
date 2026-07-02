class User < ApplicationRecord
  validates :username, :email, :password, presence: true
  validates :username, :email, uniqueness: true
  validates :username, length: { minimum: 4 }
  validates :username, length: { maximum: 12 }
  validates :password, length: { minimum: 6 }
  validates :password, length: { maximum: 16 }

  has_many :posts
end
