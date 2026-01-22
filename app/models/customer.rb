class Customer < ApplicationRecord
  validates :name, presence: true
  validates :registration_number, 
            format: { with: /\AT\d{13}\z/, message: "はT+13桁の形式である必要があります" },
            allow_blank: true
  validates :address, presence: true
  validates :phone, presence: true
  
  has_many :invoices, dependent: :restrict_with_error
  
  scope :active, -> { where(active: true) }
end
