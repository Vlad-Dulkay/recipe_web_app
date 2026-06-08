require "test_helper"

class ReceiptTest < ActiveSupport::TestCase
  setup do
    @user = users(:one)
    @receipt = receipts(:one)
  end

  test "valid receipt is valid" do
    assert @receipt.valid?
  end

  test "title must be present" do
    @receipt.title = ""
    assert_not @receipt.valid?
    assert_includes @receipt.errors[:title], "can't be blank"
  end

  test "title must be at least 3 characters" do
    @receipt.title = "ab"
    assert_not @receipt.valid?
  end

  test "title must be at most 75 characters" do
    @receipt.title = "а" * 76
    assert_not @receipt.valid?
  end

  test "tags must be present" do
    @receipt.tags = ""
    assert_not @receipt.valid?
  end

  test "average_rating returns 0 when no ratings" do
    assert_equal 0, @receipt.average_rating
  end

  test "average_rating calculates correctly" do
    @receipt.ratings.create!(user: users(:two), value: 4)
    assert_equal 4.0, @receipt.average_rating
  end

  test "belongs_to user" do
    assert_equal @user, @receipt.user
  end
end
