class CreateUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.string :username
      t.string :email
      t.integer :age
      t.boolean :is_superuser
      t.boolean :is_staff
      t.boolean :is_active
      t.datetime :date_joined
      t.string :password_digest

      t.timestamps
    end
  end
end
