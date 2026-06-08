class RatingsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_receipt

  def create
    if current_user == @receipt.user
      redirect_to @receipt, alert: "Не можна оцінювати власний рецепт."
      return
    end

    @rating = Rating.find_or_initialize_by(user: current_user, receipt: @receipt)
    @rating.value = rating_params[:value].to_i

    if @rating.save
      redirect_to @receipt, notice: "Оцінку збережено."
    else
      redirect_to @receipt, alert: "Не вдалося зберегти оцінку."
    end
  end

  private

  def set_receipt
    @receipt = Receipt.find(params[:receipt_id])
  end

  def rating_params
    params.require(:rating).permit(:value)
  end
end
