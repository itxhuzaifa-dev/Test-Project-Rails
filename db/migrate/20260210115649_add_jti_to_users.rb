class AddJtiToUsers < ActiveRecord::Migration[7.1]
  def change
    add_column :members, :jti, :string, null: false
    add_index :members, :jti, unique: true
  end
end
