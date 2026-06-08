class AddUserAndCategoryToReceipts < ActiveRecord::Migration[8.1]
  def change
    add_reference :receipts, :user, foreign_key: true
    add_reference :receipts, :category, foreign_key: true
  end
end
