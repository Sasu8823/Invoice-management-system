class Invoice < ApplicationRecord
  belongs_to :issuer
  belongs_to :customer
  belongs_to :user
  has_many :invoice_line_items, dependent: :destroy
  has_many_attached :pdf_files
  
  accepts_nested_attributes_for :invoice_line_items, allow_destroy: true, reject_if: :all_blank
  
  enum status: { draft: 0, final: 1, sent: 2 }
  
  validates :issued_on, presence: true
  validates :due_on, presence: true
  validates :number, uniqueness: true, allow_nil: true
  validate :due_on_after_issued_on
  
  before_validation :set_defaults, on: :create
  
  # 確定時に保存されるスナップショット
  # JSON型のカラムは自動的にシリアライズされるため、serializeは不要
  
  def can_edit?
    draft?
  end
  
  def can_finalize?
    draft? && invoice_line_items.any? && validation_result[:errors].empty?
  end
  
  def validation_result
    @validation_result ||= Invoices::Validator.call(self)
  end
  
  def calculate_totals
    Invoices::Calculator.call(self)
  end
  
  def status_i18n
    I18n.t("enums.invoice.status.#{status}")
  end
  
  private
  
  def set_defaults
    self.issued_on ||= Date.current
    self.due_on ||= 30.days.from_now.to_date
    self.status ||= :draft
  end
  
  def due_on_after_issued_on
    return unless issued_on && due_on
    
    errors.add(:due_on, "は発行日以降である必要があります") if due_on < issued_on
  end
end
