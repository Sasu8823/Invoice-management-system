class CreateInvoices < ActiveRecord::Migration[7.1]
  def change
    create_table :invoices do |t|
      t.string :number, null: true
      t.references :issuer, null: false, foreign_key: true
      t.references :customer, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.date :issued_on, null: false
      t.date :due_on, null: false
      t.integer :status, default: 0, null: false
      t.json :totals_snapshot
      t.timestamps null: false
    end
    
    add_index :invoices, :number, unique: true
    add_index :invoices, :status
    add_index :invoices, :issued_on
  end
end
