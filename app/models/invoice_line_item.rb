class InvoiceLineItem < ApplicationRecord
  belongs_to :invoice
  
  enum tax_category: { standard: 0, reduced: 1, exempt: 2 }
  
  validates :description, presence: true
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :unit_price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :tax_rate, presence: true, inclusion: { in: [0, 8, 10] }
  
  before_validation :set_tax_rate_from_category
  
  def subtotal
    (quantity * unit_price).round
  end
  
  def tax_amount
    return 0 if tax_rate.zero?
    (subtotal * tax_rate / 100.0).round
  end
  
  def total
    subtotal + tax_amount
  end
  
  private
  
  def set_tax_rate_from_category
    self.tax_rate = case tax_category
                     when 'standard'
                       10
                     when 'reduced'
                       8
                     when 'exempt'
                       0
                     else
                       tax_rate || 10
                     end
  end
end
