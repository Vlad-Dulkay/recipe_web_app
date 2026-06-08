require "test_helper"

module Admin
  class ReceiptsControllerTest < ActionDispatch::IntegrationTest
    setup do
      @admin   = users(:admin_user)
      @user    = users(:one)
      @receipt = receipts(:one)
    end

    test "admin can view receipts list" do
      sign_in @admin
      get admin_receipts_url
      assert_response :success
    end

    test "admin can destroy any receipt" do
      sign_in @admin
      assert_difference("Receipt.count", -1) do
        delete admin_receipt_url(@receipt)
      end
      assert_redirected_to admin_receipts_url
    end

    test "non-admin cannot access admin receipts" do
      sign_in @user
      get admin_receipts_url
      assert_redirected_to root_url
    end

    test "guest cannot access admin receipts" do
      get admin_receipts_url
      assert_redirected_to new_user_session_url
    end
  end
end
