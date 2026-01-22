module Invoices
  class Validator
    def self.call(invoice)
      new(invoice).validate
    end
    
    def initialize(invoice)
      @invoice = invoice
      @errors = []
      @warnings = []
    end
    
    def validate
      validate_issuer
      validate_customer
      validate_line_items
      validate_totals
      
      {
        errors: @errors,
        warnings: @warnings,
        valid: @errors.empty?
      }
    end
    
    private
    
    attr_reader :invoice
    
    def validate_issuer
      if invoice.issuer.nil?
        @errors << "発行者が設定されていません"
      elsif invoice.issuer.registration_number.blank?
        @errors << "発行者の登録番号が設定されていません"
      end
    end
    
    def validate_customer
      if invoice.customer.nil?
        @errors << "請求先が設定されていません"
      elsif invoice.customer.registration_number.blank?
        @warnings << "請求先の登録番号が設定されていません（適格請求書として発行できません）"
      end
    end
    
    def validate_line_items
      if invoice.invoice_line_items.empty?
        @errors << "明細が1件以上必要です"
        return
      end
      
      invoice.invoice_line_items.each_with_index do |item, index|
        if item.description.blank?
          @errors << "明細#{index + 1}: 摘要が入力されていません"
        end
        
        if item.quantity.nil? || item.quantity <= 0
          @errors << "明細#{index + 1}: 数量が正しくありません"
        end
        
        if item.unit_price.nil? || item.unit_price < 0
          @errors << "明細#{index + 1}: 単価が正しくありません"
        end
        
        unless [0, 8, 10].include?(item.tax_rate)
          @errors << "明細#{index + 1}: 税率が正しくありません（0, 8, 10のいずれかである必要があります）"
        end
      end
    end
    
    def validate_totals
      totals = Invoices::Calculator.call(invoice)
      
      if totals[:grand_total] <= 0
        @errors << "合計金額が0円以下です"
      end
      
      if totals[:grand_total] > 999_999_999_999
        @warnings << "合計金額が非常に大きいです（999,999,999,999円を超えています）"
      end
    end
  end
end
