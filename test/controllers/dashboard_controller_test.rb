require "test_helper"

class DashboardControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user  = users(:one)
    @admin = users(:admin_user)
  end

  test "guest cannot access dashboard" do
    get dashboard_url
    assert_redirected_to new_user_session_url
  end

  test "authenticated user can access dashboard index" do
    sign_in @user
    get dashboard_url
    assert_response :success
  end

  test "authenticated user can access saved receipts" do
    sign_in @user
    get saved_dashboard_url
    assert_response :success
  end

  test "authenticated user can access settings" do
    sign_in @user
    get settings_dashboard_url
    assert_response :success
  end

  test "user can update username" do
    sign_in @user
    patch update_settings_dashboard_url, params: { user: { username: "new_name" } }
    assert_equal "new_name", @user.reload.username
    assert_redirected_to settings_dashboard_url
  end

  test "admin can access dashboard (no server restriction)" do
    sign_in @admin
    get dashboard_url
    assert_response :success
  end
end
