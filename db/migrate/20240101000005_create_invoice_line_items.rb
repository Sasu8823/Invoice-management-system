class CreateInvoiceLineItems < ActiveRecord::Migration[7.1]
  def change
    create_table :invoice_line_items do |t|
      t.references :invoice, null: false, foreign_key: true, index: true
      t.string :description, null: false
      t.decimal :quantity, precision: 10, scale: 2, null: false
      t.integer :unit_price, null: false
      t.integer :tax_category, default: 0, null: false
      t.integer :tax_rate, null: false
      t.timestamps null: false
    end
  end
end
