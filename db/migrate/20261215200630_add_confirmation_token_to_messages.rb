class AddConfirmationTokenToMessages < ActiveRecord::Migration[8.1]
  def change
    add_column :messages, :confirmation_token, :string
    add_index :messages, :confirmation_token, unique: true
  end
end
