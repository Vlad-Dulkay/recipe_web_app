require "test_helper"

class CommentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @receipt = receipts(:one)
    @owner   = users(:one)
    @other   = users(:two)
    @admin   = users(:admin_user)
  end

  # Create
  test "guest cannot create comment" do
    post receipt_comments_url(@receipt), params: { comment: { body: "test" } }
    assert_redirected_to new_user_session_url
  end

  test "authenticated user can create comment" do
    sign_in @other
    assert_difference("Comment.count", 1) do
      post receipt_comments_url(@receipt), params: { comment: { body: "Чудово!" } }
    end
    assert_redirected_to receipt_url(@receipt)
  end

  test "owner can comment on own receipt" do
    sign_in @owner
    assert_difference("Comment.count", 1) do
      post receipt_comments_url(@receipt), params: { comment: { body: "Власний коментар" } }
    end
    assert_redirected_to receipt_url(@receipt)
  end

  test "blank comment body is rejected" do
    sign_in @other
    assert_no_difference("Comment.count") do
      post receipt_comments_url(@receipt), params: { comment: { body: "" } }
    end
    assert_redirected_to receipt_url(@receipt)
  end

  # Edit / Update
  test "owner can edit own comment" do
    sign_in @other
    comment = Comment.create!(user: @other, receipt: @receipt, body: "original")
    get edit_receipt_comment_url(@receipt, comment)
    assert_response :success
  end

  test "non-owner cannot edit comment — redirected" do
    comment = Comment.create!(user: @other, receipt: @receipt, body: "original")
    sign_in @owner
    get edit_receipt_comment_url(@receipt, comment)
    assert_redirected_to receipt_url(@receipt)
  end

  test "owner can update own comment" do
    sign_in @other
    comment = Comment.create!(user: @other, receipt: @receipt, body: "original")
    patch receipt_comment_url(@receipt, comment), params: { comment: { body: "updated" } }
    assert_equal "updated", comment.reload.body
  end

  # Destroy
  test "owner can destroy own comment" do
    sign_in @other
    comment = Comment.create!(user: @other, receipt: @receipt, body: "delete me")
    assert_difference("Comment.count", -1) do
      delete receipt_comment_url(@receipt, comment)
    end
    assert_redirected_to receipt_url(@receipt)
  end

  test "non-owner cannot destroy comment" do
    comment = Comment.create!(user: @other, receipt: @receipt, body: "delete me")
    sign_in @owner
    assert_no_difference("Comment.count") do
      delete receipt_comment_url(@receipt, comment)
    end
    assert_redirected_to receipt_url(@receipt)
  end

  test "admin can destroy any comment" do
    sign_in @admin
    comment = Comment.create!(user: @other, receipt: @receipt, body: "moderate me")
    assert_difference("Comment.count", -1) do
      delete receipt_comment_url(@receipt, comment)
    end
    assert_redirected_to receipt_url(@receipt)
  end
end
