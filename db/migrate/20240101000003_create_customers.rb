class CreateCustomers < ActiveRecord::Migration[7.1]
  def change
    create_table :customers do |t|
      t.string :name, null: false
      t.string :registration_number
      t.text :address, null: false
      t.string :phone, null: false
      t.boolean :active, default: true, null: false
      t.timestamps null: false
    end
    
    add_index :customers, :registration_number
    add_index :customers, :active
  end
end
