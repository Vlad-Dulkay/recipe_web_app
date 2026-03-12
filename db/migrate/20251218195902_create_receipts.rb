class CreateReceipts < ActiveRecord::Migration[8.1]
  def change
    create_table :receipts do |t|
      t.string :title
      t.text :tags

      t.timestamps
    end
  end
end
