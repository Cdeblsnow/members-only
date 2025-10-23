class Post < ApplicationRecord
  belongs_to :user

  validates :title, presence: true, length: { minimum: 6, maximum: 30 }
  validates :body, presence: true, length: { minimum: 6, maximum: 150 }
end
