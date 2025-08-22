class CreateCompanies < ActiveRecord::Migration[8.0]
  def change
    create_table :companies do |t|
      t.string :name, null: false, default: ""
      t.string :industry, default: ""
      t.string :website, default: ""
      t.string :address, default: ""

      t.timestamps
    end
  end
end
