class InvoicePolicy < ApplicationPolicy
  def index?
    true
  end
  
  def show?
    true
  end
  
  def create?
    true
  end
  
  def update?
    record.draft? && (user.admin? || user.accountant? || record.user == user)
  end
  
  def destroy?
    record.draft? && (user.admin? || record.user == user)
  end
  
  def finalize?
    record.draft? && (user.admin? || user.accountant?)
  end
  
  def send_invoice?
    record.final? && (user.admin? || user.accountant?)
  end
  
  def preview_pdf?
    true
  end
  
  def download_pdf?
    record.final? || record.sent?
  end
  
  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      else
        scope.where(user: user)
      end
    end
  end
end
