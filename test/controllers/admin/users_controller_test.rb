require "test_helper"

module Admin
  class UsersControllerTest < ActionDispatch::IntegrationTest
    setup do
      @admin = users(:admin_user)
      @user  = users(:one)
    end

    test "admin can view users list" do
      sign_in @admin
      get admin_users_url
      assert_response :success
    end

    test "admin can block a user" do
      sign_in @admin
      patch admin_user_url(@user)
      @user.reload
      assert @user.blocked?
    end

    test "admin can unblock a user" do
      @user.update!(blocked: true)
      sign_in @admin
      patch admin_user_url(@user)
      @user.reload
      assert_not @user.blocked?
    end

    test "non-admin cannot access admin users" do
      sign_in @user
      get admin_users_url
      assert_redirected_to root_url
    end

    test "guest cannot access admin users" do
      get admin_users_url
      assert_redirected_to new_user_session_url
    end
  end
end
