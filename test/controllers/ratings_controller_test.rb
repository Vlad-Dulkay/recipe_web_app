require "test_helper"

class RatingsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @receipt = receipts(:one)
    @owner   = users(:one)
    @other   = users(:two)
  end

  test "guest cannot create rating — redirects to login" do
    post receipt_ratings_url(@receipt), params: { rating: { value: 4 } }
    assert_redirected_to new_user_session_url
  end

  test "owner cannot rate own receipt" do
    sign_in @owner
    assert_no_difference("Rating.count") do
      post receipt_ratings_url(@receipt), params: { rating: { value: 5 } }
    end
    assert_redirected_to receipt_url(@receipt)
  end

  test "non-owner can create rating" do
    sign_in @other
    assert_difference("Rating.count", 1) do
      post receipt_ratings_url(@receipt), params: { rating: { value: 4 } }
    end
    assert_redirected_to receipt_url(@receipt)
    assert_equal 4, Rating.last.value
  end

  test "non-owner can update existing rating" do
    sign_in @other
    Rating.create!(user: @other, receipt: @receipt, value: 2)
    assert_no_difference("Rating.count") do
      post receipt_ratings_url(@receipt), params: { rating: { value: 5 } }
    end
    assert_equal 5, Rating.find_by(user: @other, receipt: @receipt).value
  end
end
