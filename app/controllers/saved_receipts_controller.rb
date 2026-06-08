class SavedReceiptsController < ApplicationController
  before_action :authenticate_user!

  def create
    @receipt = Receipt.find(params[:receipt_id])

    if current_user == @receipt.user
      redirect_to @receipt, alert: "Не можна зберігати власний рецепт."
      return
    end

    current_user.saved_receipts.find_or_create_by!(receipt: @receipt)
    redirect_to @receipt, notice: "Рецепт збережено до колекції."
  rescue ActiveRecord::RecordInvalid
    redirect_to @receipt, alert: "Рецепт вже у вашій колекції."
  end

  def destroy
    saved = current_user.saved_receipts.find_by(receipt_id: params[:id])
    if saved
      saved.destroy!
      redirect_to request.referer || receipts_path, notice: "Рецепт видалено з колекції.", status: :see_other
    else
      redirect_to request.referer || receipts_path, alert: "Рецепт не знайдено у вашій колекції.", status: :see_other
    end
  end
end
