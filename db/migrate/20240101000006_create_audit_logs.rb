class CreateAuditLogs < ActiveRecord::Migration[7.1]
  def change
    create_table :audit_logs do |t|
      t.references :user, null: true, foreign_key: true, index: true
      t.references :invoice, null: true, foreign_key: true, index: true
      t.integer :action_type, null: false
      t.text :details
      t.timestamps null: false
    end
    
    add_index :audit_logs, :action_type
    add_index :audit_logs, :created_at
  end
end
