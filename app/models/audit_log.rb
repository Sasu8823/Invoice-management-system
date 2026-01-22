class AuditLog < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :invoice, optional: true
  
  enum action_type: {
    created: 0,
    updated: 1,
    finalized: 2,
    sent: 3,
    downloaded: 4
  }
  
  scope :recent, -> { order(created_at: :desc) }
  scope :for_invoice, ->(invoice_id) { where(invoice_id: invoice_id) }
  
  def action_type_i18n
    case action_type
    when 'created'
      '作成'
    when 'updated'
      '更新'
    when 'finalized'
      '確定'
    when 'sent'
      '送付'
    when 'downloaded'
      'ダウンロード'
    else
      action_type
    end
  end
end
