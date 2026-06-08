require "test_helper"

class RatingTest < ActiveSupport::TestCase
  setup do
    @rating = Rating.new(
      user: users(:one),
      receipt: receipts(:two),
      value: 4
    )
  end

  test "valid rating is valid" do
    assert @rating.valid?
  end

  test "value must be between 1 and 5" do
    @rating.value = 0
    assert_not @rating.valid?
    @rating.value = 6
    assert_not @rating.valid?
    @rating.value = 3
    assert @rating.valid?
  end

  test "one rating per user per receipt" do
    @rating.save!
    duplicate = Rating.new(user: users(:one), receipt: receipts(:two), value: 5)
    assert_not duplicate.valid?
  end
end
