module Admin
  class UsersController < BaseController
    def index
      @users = User.where(role: :user).order(:username)
    end

    def update
      @user = User.where(role: :user).find(params[:id])
      @user.update!(blocked: !@user.blocked?)
      status = @user.blocked? ? "заблоковано" : "розблоковано"
      redirect_to admin_users_path, notice: "Користувача #{@user.username} #{status}."
    end
  end
end
