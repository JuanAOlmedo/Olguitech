class RemoveConfimedAtFromUsers < ActiveRecord::Migration[8.1]
  def up
    execute <<~SQL
      UPDATE messages
      SET confirmed_at = users.confirmed_at
      FROM users
      WHERE messages.user_id = users.id
            AND messages.confirmed_at IS NULL
    SQL

    remove_column :users, :confirmed_at
    remove_column :users, :confirmation_token
    remove_column :users, :confirmation_sent_at
  end

  def down
    add_column :users, :confirmed_at, :datetime
    add_column :users, :confirmation_token, :string
    add_column :users, :confirmation_sent_at, :datetime
  end
end
