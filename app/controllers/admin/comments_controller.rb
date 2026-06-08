module Admin
  class CommentsController < BaseController
    def index
      @comments = Comment.includes(:user, :receipt).order(created_at: :desc)
    end

    def destroy
      @comment = Comment.find(params[:id])
      @comment.destroy!
      redirect_to admin_comments_path, notice: "Коментар видалено.", status: :see_other
    end
  end
end
