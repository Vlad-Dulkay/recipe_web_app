require "test_helper"

class SavedReceiptTest < ActiveSupport::TestCase
  test "user can save a receipt" do
    saved = SavedReceipt.new(user: users(:one), receipt: receipts(:two))
    assert saved.valid?
  end

  test "cannot save the same receipt twice" do
    SavedReceipt.create!(user: users(:one), receipt: receipts(:two))
    duplicate = SavedReceipt.new(user: users(:one), receipt: receipts(:two))
    assert_not duplicate.valid?
  end
end
