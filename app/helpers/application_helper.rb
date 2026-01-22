module ApplicationHelper
  def status_i18n_for(model)
    case model.status
    when 'draft'
      '下書き'
    when 'final'
      '確定'
    when 'sent'
      '送付済み'
    else
      model.status
    end
  end
end
