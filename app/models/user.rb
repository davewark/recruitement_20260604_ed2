class User < ApplicationRecord
  has_many :user_answers
  has_one :user_level
end