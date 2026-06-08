class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @receipts = current_user.receipts.includes(:category, :ratings).order(created_at: :desc)
  end

  def saved
    @saved_receipts = current_user.saved_receipts.includes(receipt: [ :user, :category, :ratings ]).order(created_at: :desc)
  end

  def settings
  end

  def update_settings
    if params[:user][:password].blank?
      result = current_user.update_without_password(settings_params_without_password)
    else
      result = current_user.update_with_password(settings_params_with_password)
    end

    if result
      bypass_sign_in(current_user)
      redirect_to settings_dashboard_path, notice: "Профіль оновлено."
    else
      render :settings, status: :unprocessable_entity
    end
  end

  private

  def settings_params_without_password
    params.require(:user).permit(:username)
  end

  def settings_params_with_password
    params.require(:user).permit(:username, :password, :password_confirmation, :current_password)
  end
end
