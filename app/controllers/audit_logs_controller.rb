class AuditLogsController < ApplicationController
  def index
    @audit_logs = AuditLog.recent.includes(:user, :invoice).limit(100)
  end
  
  def show
    @audit_log = AuditLog.find(params[:id])
  end
end
