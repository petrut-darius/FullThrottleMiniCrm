class CreateContacts < ActiveRecord::Migration[8.0]
  def change
    create_table :contacts do |t|
      t.string :first_name, null: false, default: ""
      t.string :last_name, null: false, default: ""
      t.string :email, null: false, default: ""
      t.string :phone, default: ""
      t.references :company, null: false, foreign_key: true
      t.string :role, null: false, default: ""

      t.timestamps
    end
  end
end
