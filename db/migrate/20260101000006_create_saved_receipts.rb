class CreateSavedReceipts < ActiveRecord::Migration[8.1]
  def change
    create_table :saved_receipts do |t|
      t.references :user, null: false, foreign_key: true
      t.references :receipt, null: false, foreign_key: true
      t.timestamps
    end
    add_index :saved_receipts, [ :user_id, :receipt_id ], unique: true
  end
end
