class IssuersController < ApplicationController
  before_action :set_issuer, only: [:show, :edit, :update, :destroy]
  
  def index
    @issuers = Issuer.all
  end
  
  def show
  end
  
  def new
    @issuer = Issuer.new
  end
  
  def create
    @issuer = Issuer.new(issuer_params)
    
    if @issuer.save
      redirect_to @issuer, notice: '発行者を作成しました'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
  end
  
  def update
    if @issuer.update(issuer_params)
      redirect_to @issuer, notice: '発行者を更新しました'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @issuer.destroy
    redirect_to issuers_path, notice: '発行者を削除しました'
  end
  
  private
  
  def set_issuer
    @issuer = Issuer.find(params[:id])
  end
  
  def issuer_params
    params.require(:issuer).permit(:name, :registration_number, :address, :phone)
  end
end
