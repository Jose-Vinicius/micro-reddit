class User < ApplicationRecord
  validates :name, presence: true, length: { minimum: 3, maximum: 100 }
  validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }

  has_many :comments, dependent: :destroy
  has_many :posts, dependent: :destroy
end
