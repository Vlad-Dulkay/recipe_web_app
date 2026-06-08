require "test_helper"

class SavedReceiptsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @receipt       = receipts(:one)
    @other_receipt = receipts(:two)
    @owner         = users(:one)
    @other         = users(:two)
  end

  test "guest cannot save receipt — redirects to login" do
    post saved_receipts_url, params: { receipt_id: @receipt.id }
    assert_redirected_to new_user_session_url
  end

  test "owner cannot save own receipt" do
    sign_in @owner
    assert_no_difference("SavedReceipt.count") do
      post saved_receipts_url, params: { receipt_id: @receipt.id }
    end
    assert_redirected_to receipt_url(@receipt)
  end

  test "non-owner can save receipt" do
    sign_in @other
    assert_difference("SavedReceipt.count", 1) do
      post saved_receipts_url, params: { receipt_id: @receipt.id }
    end
    assert_redirected_to receipt_url(@receipt)
  end

  test "saving same receipt twice does not duplicate" do
    sign_in @other
    post saved_receipts_url, params: { receipt_id: @receipt.id }
    assert_no_difference("SavedReceipt.count") do
      post saved_receipts_url, params: { receipt_id: @receipt.id }
    end
  end

  test "non-owner can remove saved receipt" do
    sign_in @other
    saved = SavedReceipt.create!(user: @other, receipt: @receipt)
    assert_difference("SavedReceipt.count", -1) do
      delete saved_receipt_url(id: @receipt.id)
    end
  end

  test "guest cannot remove saved receipt" do
    delete saved_receipt_url(id: @receipt.id)
    assert_redirected_to new_user_session_url
  end
end
