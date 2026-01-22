class InvoicesController < ApplicationController
  before_action :set_invoice, only: [:show, :edit, :update, :destroy, :finalize, :send_invoice, :preview_pdf, :download_pdf]
  
  def index
    @invoices = policy_scope(Invoice).includes(:issuer, :customer, :user).order(created_at: :desc)
  end
  
  def show
    @totals = @invoice.calculate_totals
    @validation = @invoice.validation_result
  end
  
  def new
    @invoice = Invoice.new(
      issuer: Issuer.default,
      user: current_user,
      issued_on: Date.current,
      due_on: 30.days.from_now.to_date
    )
    @invoice.invoice_line_items.build
    authorize @invoice
  end
  
  def create
    @invoice = Invoice.new(invoice_params)
    @invoice.user = current_user
    authorize @invoice
    
    if @invoice.save
      AuditLog.create!(
        user: current_user,
        invoice: @invoice,
        action_type: :created,
        details: { number: @invoice.number }.to_json
      )
      redirect_to @invoice, notice: '請求書を作成しました'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
    unless @invoice.can_edit?
      redirect_to @invoice, alert: '確定済みの請求書は編集できません'
      return
    end
  end
  
  def update
    unless @invoice.can_edit?
      redirect_to @invoice, alert: '確定済みの請求書は編集できません'
      return
    end
    
    if @invoice.update(invoice_params)
      AuditLog.create!(
        user: current_user,
        invoice: @invoice,
        action_type: :updated,
        details: { number: @invoice.number }.to_json
      )
      redirect_to @invoice, notice: '請求書を更新しました'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    unless @invoice.can_edit?
      redirect_to @invoice, alert: '確定済みの請求書は削除できません'
      return
    end
    
    @invoice.destroy
    redirect_to invoices_path, notice: '請求書を削除しました'
  end
  
  def finalize
    authorize @invoice, :finalize?
    
    result = Invoices::Finalizer.call(@invoice, current_user)
    
    if result[:success]
      redirect_to @invoice, notice: '請求書を確定しました'
    else
      redirect_to @invoice, alert: "確定に失敗しました: #{result[:errors].join(', ')}"
    end
  end
  
  def send_invoice
    authorize @invoice, :send_invoice?
    
    if @invoice.final?
      @invoice.update!(status: :sent)
      AuditLog.create!(
        user: current_user,
        invoice: @invoice,
        action_type: :sent,
        details: { number: @invoice.number, sent_at: Time.current }.to_json
      )
      redirect_to @invoice, notice: '請求書を送付済みにしました'
    else
      redirect_to @invoice, alert: '確定済みの請求書のみ送付できます'
    end
  end
  
  def preview_pdf
    authorize @invoice, :preview_pdf?
    @totals = @invoice.calculate_totals
    render 'pdf', layout: 'pdf'
  end
  
  def download_pdf
    authorize @invoice, :download_pdf?
    
    if @invoice.pdf_files.attached?
      pdf = @invoice.pdf_files.first
      AuditLog.create!(
        user: current_user,
        invoice: @invoice,
        action_type: :downloaded,
        details: { number: @invoice.number }.to_json
      )
      redirect_to rails_blob_path(pdf, disposition: 'attachment')
    else
      redirect_to @invoice, alert: 'PDFファイルが見つかりません'
    end
  end
  
  private
  
  def set_invoice
    @invoice = Invoice.find(params[:id])
    authorize @invoice
  end
  
  def invoice_params
    params.require(:invoice).permit(
      :issuer_id, :customer_id, :issued_on, :due_on, :status,
      invoice_line_items_attributes: [:id, :description, :quantity, :unit_price, :tax_category, :tax_rate, :_destroy]
    )
  end
end
