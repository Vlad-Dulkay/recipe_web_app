module Admin
  class DashboardController < BaseController
    def index
      @receipts_count = Receipt.count
      @users_count = User.where(role: :user).count
      @comments_count = Comment.count
      @blocked_count = User.where(blocked: true).count
    end
  end
end
