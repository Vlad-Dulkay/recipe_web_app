class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :receipt

  validates :body, presence: { message: "не може бути порожнім" }
end
