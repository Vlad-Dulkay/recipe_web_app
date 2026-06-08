require "test_helper"

class ReceiptsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @receipt = receipts(:one)
    @owner   = users(:one)
    @other   = users(:two)
    @admin   = users(:admin_user)
  end

  # Public access
  test "guest can get index" do
    get receipts_url
    assert_response :success
  end

  test "guest can show a receipt" do
    get receipt_url(@receipt)
    assert_response :success
  end

  test "guest cannot get new — redirects to login" do
    get new_receipt_url
    assert_redirected_to new_user_session_url
  end

  # Owner actions
  test "owner can get new" do
    sign_in @owner
    get new_receipt_url
    assert_response :success
  end

  test "owner can create receipt" do
    sign_in @owner
    assert_difference("Receipt.count") do
      post receipts_url, params: { receipt: { title: "Новий рецепт", tags: "тест тестовий" } }
    end
    assert_redirected_to receipt_url(Receipt.last)
  end

  test "owner can get edit" do
    sign_in @owner
    get edit_receipt_url(@receipt)
    assert_response :success
  end

  test "owner can update receipt" do
    sign_in @owner
    patch receipt_url(@receipt), params: { receipt: { title: "Оновлений борщ", tags: @receipt.tags } }
    assert_redirected_to receipt_url(@receipt)
  end

  test "owner can destroy receipt" do
    sign_in @owner
    assert_difference("Receipt.count", -1) do
      delete receipt_url(@receipt)
    end
    assert_redirected_to receipts_url
  end

  # Non-owner cannot edit/destroy
  test "non-owner cannot get edit — redirects to root" do
    sign_in @other
    get edit_receipt_url(@receipt)
    assert_redirected_to root_url
  end

  test "non-owner cannot destroy — redirects to root" do
    sign_in @other
    assert_no_difference("Receipt.count") do
      delete receipt_url(@receipt)
    end
    assert_redirected_to root_url
  end

  # Admin can edit/destroy any
  test "admin can edit any receipt" do
    sign_in @admin
    get edit_receipt_url(@receipt)
    assert_response :success
  end

  test "admin can destroy any receipt" do
    sign_in @admin
    assert_difference("Receipt.count", -1) do
      delete receipt_url(@receipt)
    end
    assert_redirected_to receipts_url
  end

  # Review action — combined rating + comment
  test "guest cannot post review — redirects to login" do
    post review_receipt_url(@receipt), params: { review: { rating_value: "4" } }
    assert_redirected_to new_user_session_url
  end

  test "owner cannot post review — redirected with alert" do
    sign_in @owner
    assert_no_difference([ "Rating.count", "Comment.count" ]) do
      post review_receipt_url(@receipt), params: { review: { rating_value: "5" } }
    end
    assert_redirected_to receipt_url(@receipt)
  end

  test "admin cannot post review — redirected with alert" do
    sign_in @admin
    assert_no_difference([ "Rating.count", "Comment.count" ]) do
      post review_receipt_url(@receipt), params: { review: { rating_value: "3" } }
    end
    assert_redirected_to receipt_url(@receipt)
  end

  test "non-owner with both fields empty — redirected with alert" do
    sign_in @other
    assert_no_difference([ "Rating.count", "Comment.count" ]) do
      post review_receipt_url(@receipt), params: { review: { rating_value: "", comment_body: "" } }
    end
    assert_redirected_to receipt_url(@receipt)
  end

  test "non-owner can post rating only" do
    sign_in @other
    assert_difference("Rating.count", 1) do
      assert_no_difference("Comment.count") do
        post review_receipt_url(@receipt), params: { review: { rating_value: "4", comment_body: "" } }
      end
    end
    assert_redirected_to receipt_url(@receipt)
    assert_equal 4, Rating.last.value
  end

  test "non-owner can post comment only" do
    sign_in @other
    assert_no_difference("Rating.count") do
      assert_difference("Comment.count", 1) do
        post review_receipt_url(@receipt), params: { review: { rating_value: "", comment_body: "Чудовий рецепт!" } }
      end
    end
    assert_redirected_to receipt_url(@receipt)
    assert_equal "Чудовий рецепт!", Comment.last.body
  end

  test "non-owner can post rating and comment together" do
    sign_in @other
    assert_difference("Rating.count", 1) do
      assert_difference("Comment.count", 1) do
        post review_receipt_url(@receipt), params: { review: { rating_value: "5", comment_body: "Смачно!" } }
      end
    end
    assert_redirected_to receipt_url(@receipt)
  end

  test "non-owner can update existing rating via review" do
    sign_in @other
    Rating.create!(user: @other, receipt: @receipt, value: 3)
    assert_no_difference("Rating.count") do
      post review_receipt_url(@receipt), params: { review: { rating_value: "5", comment_body: "" } }
    end
    assert_equal 5, Rating.find_by(user: @other, receipt: @receipt).value
  end

  # Owner cannot rate own recipe via direct ratings route
  test "owner cannot rate own receipt via ratings route" do
    sign_in @owner
    assert_no_difference("Rating.count") do
      post receipt_ratings_url(@receipt), params: { rating: { value: 5 } }
    end
    assert_redirected_to receipt_url(@receipt)
  end
end
