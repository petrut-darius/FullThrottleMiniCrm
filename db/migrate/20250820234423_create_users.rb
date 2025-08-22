class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :username, null: false, default: ""
      t.string :password_digest, null: false, default: ""
      t.string :first_name, null: false, default: ""
      t.string :last_name, null: false, default: ""
      t.string :email, null: false, default: ""
      t.string :phone, null: false, default: ""

      t.timestamps
    end

    add_reference :companies, :user, foreign_key: true
    add_reference :contacts, :user, foreign_key: true
    add_reference :deals, :user, foreign_key: true
  end
end
