class User < ApplicationRecord
  has_secure_password
  has_many :tweets,dependent: :destroy
  has_many :likes,dependent: :destroy
  has_many :like_tweets, through: :likes, source: :tweet
  
  has_secure_password
end