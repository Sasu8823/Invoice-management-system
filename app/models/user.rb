class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  
  has_many :invoices, dependent: :destroy
  has_many :audit_logs, dependent: :nullify
  
  enum role: { user: 0, admin: 1, accountant: 2 }
  
  def can_edit_invoice?(invoice)
    admin? || (accountant? && invoice.draft?)
  end
  
  def can_finalize_invoice?(invoice)
    admin? || accountant?
  end
end
