class CreateIssuers < ActiveRecord::Migration[7.1]
  def change
    create_table :issuers do |t|
      t.string :name, null: false
      t.string :registration_number, null: false
      t.text :address, null: false
      t.string :phone, null: false
      t.timestamps null: false
    end
    
    add_index :issuers, :registration_number, unique: true
  end
end
