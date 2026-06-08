require "test_helper"

class CommentTest < ActiveSupport::TestCase
  setup do
    @comment = Comment.new(
      user: users(:one),
      receipt: receipts(:one),
      body: "Чудовий рецепт!"
    )
  end

  test "valid comment is valid" do
    assert @comment.valid?
  end

  test "body must be present" do
    @comment.body = ""
    assert_not @comment.valid?
  end
end
