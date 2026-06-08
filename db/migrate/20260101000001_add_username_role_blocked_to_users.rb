class AddUsernameRoleBlockedToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :username, :string, null: false, default: ""
    add_index  :users, :username, unique: true
    add_column :users, :role, :integer, null: false, default: 0
    add_column :users, :blocked, :boolean, null: false, default: false
  end
end
