class CreateDeals < ActiveRecord::Migration[8.0]
  def change
    create_table :deals do |t|
      t.string :title, null: false, default: ""
      t.float :amount, default: ""
      t.integer :status, null: false, default: ""
      t.references :company, null: false, foreign_key: true
      t.references :contact, null: false, foreign_key: true
      t.text :description, default: ""

      t.timestamps
    end
  end
end
