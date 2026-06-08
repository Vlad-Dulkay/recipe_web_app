class ReceiptsController < ApplicationController
  before_action :set_receipt, only: [ :show, :edit, :update, :destroy, :review ]
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :authorize_owner!, only: [ :edit, :update, :destroy ]

  def index
    @categories = Category.order(:name)
    @receipts = Receipt.includes(:user, :category, :ratings)
                       .search_by_title(params[:search])
                       .by_category(params[:category_id])
                       .sorted_by(params[:sort])
  end

  def show
  end

  def new
    @receipt = Receipt.new
    @categories = Category.order(:name)
  end

  def edit
    @categories = Category.order(:name)
  end

  def create
    @receipt = Receipt.new(receipt_params)
    @receipt.user = current_user

    respond_to do |format|
      if @receipt.save
        format.html { redirect_to @receipt, notice: "Рецепт успішно створено." }
        format.json { render :show, status: :created, location: @receipt }
      else
        @categories = Category.order(:name)
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @receipt.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @receipt.update(receipt_params)
        format.html { redirect_to @receipt, notice: "Рецепт успішно оновлено.", status: :see_other }
        format.json { render :show, status: :ok, location: @receipt }
      else
        @categories = Category.order(:name)
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @receipt.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @receipt.destroy!

    respond_to do |format|
      format.html { redirect_to receipts_path, notice: "Рецепт успішно видалено.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def review
    if current_user == @receipt.user || current_user.admin?
      redirect_to @receipt, alert: "Оцінювати або коментувати можна лише чужі рецепти через цю форму."
      return
    end

    rating_value = params.dig(:review, :rating_value).presence
    comment_body = params.dig(:review, :comment_body).presence

    if rating_value.nil? && comment_body.nil?
      redirect_to @receipt, alert: "Заповніть хоча б одне поле."
      return
    end

    if rating_value
      rating = Rating.find_or_initialize_by(user: current_user, receipt: @receipt)
      rating.value = rating_value.to_i
      rating.save
    end

    if comment_body
      comment = @receipt.comments.build(body: comment_body, user: current_user)
      comment.save
    end

    redirect_to @receipt, notice: "Опубліковано."
  end

  private

  def set_receipt
    @receipt = Receipt.find(params[:id])
  end

  def authorize_owner!
    unless current_user == @receipt.user || current_user.admin?
      redirect_to root_path, alert: "Доступ заборонено."
    end
  end

  def receipt_params
    params.require(:receipt).permit(
      :title,
      :description,
      :tags,
      :category_id,
      :banner_image,
      images: []
    )
  end
end
