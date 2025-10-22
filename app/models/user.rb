class User < ApplicationRecord
  has_many :posts
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  validates :username, presence: true, length: { minimum: 6, maximum: 15 }
  validates :email, presence: true
  validates :password, presence: true, length: { minimum: 6, maximum: 15 }
end
