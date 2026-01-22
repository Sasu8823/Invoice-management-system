class Issuer < ApplicationRecord
  validates :name, presence: true
  validates :registration_number, presence: true, 
            format: { with: /\AT\d{13}\z/, message: "はT+13桁の形式である必要があります" }
  validates :address, presence: true
  validates :phone, presence: true
  
  has_many :invoices, dependent: :restrict_with_error
  
  def self.default
    first || create_default
  end
  
  private
  
  def self.create_default
    create(
      name: "株式会社サンプル",
      registration_number: "T1234567890123",
      address: "東京都千代田区1-1-1",
      phone: "03-1234-5678"
    )
  end
end
