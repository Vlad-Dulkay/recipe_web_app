class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_receipt
  before_action :set_comment, only: [ :edit, :update, :destroy ]
  before_action :authorize_comment!, only: [ :edit, :update, :destroy ]

  def create
    @comment = @receipt.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to @receipt, notice: "Коментар додано."
    else
      redirect_to @receipt, alert: "Не вдалося додати коментар."
    end
  end

  def edit
  end

  def update
    if @comment.update(comment_params)
      redirect_to @receipt, notice: "Коментар оновлено."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @comment.destroy!
    redirect_to @receipt, notice: "Коментар видалено.", status: :see_other
  end

  private

  def set_receipt
    @receipt = Receipt.find(params[:receipt_id])
  end

  def set_comment
    @comment = @receipt.comments.find(params[:id])
  end

  def authorize_comment!
    unless current_user == @comment.user || current_user.admin?
      redirect_to @receipt, alert: "Доступ заборонено."
    end
  end

  def comment_params
    params.require(:comment).permit(:body)
  end
end
