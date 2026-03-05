class Post < ApplicationRecord
  validates :title, length: { minimum: 3, maximum: 100 }, presence: true
  validates :url, length: { maximum: 255 }, presence: true

  has_many :comments, dependent: :destroy
  belongs_to :user
end
