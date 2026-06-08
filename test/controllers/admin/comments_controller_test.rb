require "test_helper"

module Admin
  class CommentsControllerTest < ActionDispatch::IntegrationTest
    setup do
      @admin   = users(:admin_user)
      @user    = users(:one)
      @receipt = receipts(:one)
      @comment = Comment.create!(user: @user, receipt: @receipt, body: "test comment")
    end

    test "admin can view comments list" do
      sign_in @admin
      get admin_comments_url
      assert_response :success
    end

    test "admin can destroy any comment" do
      sign_in @admin
      assert_difference("Comment.count", -1) do
        delete admin_comment_url(@comment)
      end
      assert_redirected_to admin_comments_url
    end

    test "non-admin cannot access admin comments" do
      sign_in @user
      get admin_comments_url
      assert_redirected_to root_url
    end

    test "guest cannot access admin comments" do
      get admin_comments_url
      assert_redirected_to new_user_session_url
    end
  end
end
