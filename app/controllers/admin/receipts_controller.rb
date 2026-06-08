module Admin
  class ReceiptsController < BaseController
    def index
      @receipts = Receipt.includes(:user, :category).order(created_at: :desc)
    end

    def destroy
      @receipt = Receipt.find(params[:id])
      @receipt.destroy!
      redirect_to admin_receipts_path, notice: "Рецепт видалено.", status: :see_other
    end
  end
end
