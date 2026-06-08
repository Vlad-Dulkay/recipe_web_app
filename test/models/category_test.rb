require "test_helper"

class CategoryTest < ActiveSupport::TestCase
  test "valid category is valid" do
    category = Category.new(name: "Супи")
    assert category.valid?
  end

  test "name must be present" do
    category = Category.new(name: "")
    assert_not category.valid?
    assert_includes category.errors[:name], "can't be blank"
  end

  test "name must be unique" do
    Category.create!(name: "Супи")
    duplicate = Category.new(name: "Супи")
    assert_not duplicate.valid?
  end

  test "name uniqueness is case-insensitive" do
    Category.create!(name: "Супи")
    duplicate = Category.new(name: "супи")
    assert_not duplicate.valid?
  end

  test "has_many receipts" do
    assert_respond_to Category.new, :receipts
  end

  test "destroying category nullifies receipt category_id" do
    category = Category.create!(name: "Тест")
    receipt = receipts(:one)
    receipt.update!(category: category)

    category.destroy!
    assert_nil receipt.reload.category_id
  end
end
