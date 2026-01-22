Rails.application.routes.draw do
  devise_for :users
  
  root 'invoices#index'
  
  resources :issuers
  resources :customers
  resources :invoices do
    member do
      post :finalize
      post :send_invoice
      get :preview_pdf
      get :download_pdf
    end
    resources :invoice_line_items, except: [:index, :show]
  end
  
  resources :audit_logs, only: [:index, :show]
end
