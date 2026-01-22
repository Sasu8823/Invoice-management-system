require 'stringio'

module Invoices
  class Finalizer
    def self.call(invoice, user)
      new(invoice, user).finalize
    end
    
    def initialize(invoice, user)
      @invoice = invoice
      @user = user
    end
    
    def finalize
      return { success: false, errors: ["請求書は下書き状態である必要があります"] } unless invoice.draft?
      
      validation = Invoices::Validator.call(invoice)
      return { success: false, errors: validation[:errors] } unless validation[:valid]
      
      ActiveRecord::Base.transaction do
        assign_number
        snapshot_totals
        generate_pdf
        update_status
        create_audit_log
        
        { success: true, invoice: invoice }
      end
    rescue StandardError => e
      { success: false, errors: [e.message] }
    end
    
    private
    
    attr_reader :invoice, :user
    
    def assign_number
      retries = 0
      max_retries = 10
      
      begin
        year = invoice.issued_on.year
        prefix = "INV-#{year}-"
        
        last_number = Invoice.where("number LIKE ?", "#{prefix}%")
                            .order(number: :desc)
                            .limit(1)
                            .pluck(:number)
                            .first
        
        if last_number
          sequence = last_number.split('-').last.to_i + 1
        else
          sequence = 1
        end
        
        invoice.number = "#{prefix}#{sequence.to_s.rjust(6, '0')}"
        invoice.save!
      rescue ActiveRecord::RecordNotUnique
        retries += 1
        raise if retries >= max_retries
        retry
      end
    end
    
    def snapshot_totals
      invoice.totals_snapshot = Invoices::Calculator.call(invoice)
      invoice.save!
    end
    
    def generate_pdf
      pdf_content = Invoices::PdfGenerator.call(invoice)
      invoice.pdf_files.attach(
        io: StringIO.new(pdf_content),
        filename: "#{invoice.number}.pdf",
        content_type: 'application/pdf'
      )
    end
    
    def update_status
      invoice.update!(status: :final)
    end
    
    def create_audit_log
      AuditLog.create!(
        user: user,
        invoice: invoice,
        action_type: :finalized,
        details: {
          number: invoice.number,
          totals: invoice.totals_snapshot
        }.to_json
      )
    end
  end
end
