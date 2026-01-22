module Invoices
  class Calculator
    def self.call(invoice)
      new(invoice).calculate
    end
    
    def initialize(invoice)
      @invoice = invoice
      @line_items = invoice.invoice_line_items
    end
    
    def calculate
      {
        subtotal_by_rate: subtotal_by_rate,
        tax_by_rate: tax_by_rate,
        total_subtotal: total_subtotal,
        total_tax: total_tax,
        grand_total: grand_total
      }
    end
    
    private
    
    attr_reader :invoice, :line_items
    
    def subtotal_by_rate
      line_items.group_by(&:tax_rate).transform_values do |items|
        items.sum(&:subtotal)
      end
    end
    
    def tax_by_rate
      line_items.group_by(&:tax_rate).transform_values do |items|
        items.sum(&:tax_amount)
      end
    end
    
    def total_subtotal
      line_items.sum(&:subtotal)
    end
    
    def total_tax
      line_items.sum(&:tax_amount)
    end
    
    def grand_total
      total_subtotal + total_tax
    end
  end
end
