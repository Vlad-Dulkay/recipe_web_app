class SavedReceipt < ApplicationRecord
  belongs_to :user
  belongs_to :receipt

  validates :user_id, uniqueness: { scope: :receipt_id }
end
