class Rating < ApplicationRecord
  belongs_to :user
  belongs_to :receipt

  validates :value, inclusion: { in: 1..5, message: "має бути від 1 до 5" }
  validates :user_id, uniqueness: { scope: :receipt_id, message: "вже оцінив цей рецепт" }
end
