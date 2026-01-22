module Invoices
  class PdfGenerator
    def self.call(invoice)
      new(invoice).generate
    end
    
    def initialize(invoice)
      @invoice = invoice
    end
    
    def generate
      html = ApplicationController.render(
        template: 'invoices/pdf',
        layout: 'pdf',
        assigns: {
          invoice: invoice,
          totals: invoice.calculate_totals
        }
      )
      
      Grover.new(html, format: 'A4', margin: { top: '20mm', bottom: '20mm', left: '15mm', right: '15mm' }).to_pdf
    end
    
    private
    
    attr_reader :invoice
  end
end
