require "test_helper"

module Admin
  class CategoriesControllerTest < ActionDispatch::IntegrationTest
    setup do
      @admin    = users(:admin_user)
      @user     = users(:one)
      @category = Category.create!(name: "Тестова категорія")
    end

    test "admin can view categories list" do
      sign_in @admin
      get admin_categories_url
      assert_response :success
    end

    test "admin can create category" do
      sign_in @admin
      assert_difference("Category.count", 1) do
        post admin_categories_url, params: { category: { name: "Нова категорія" } }
      end
      assert_redirected_to admin_categories_url
    end

    test "duplicate category name is rejected" do
      sign_in @admin
      assert_no_difference("Category.count") do
        post admin_categories_url, params: { category: { name: "Тестова категорія" } }
      end
      assert_response :unprocessable_entity
    end

    test "admin can update category" do
      sign_in @admin
      patch admin_category_url(@category), params: { category: { name: "Оновлена" } }
      assert_equal "Оновлена", @category.reload.name
      assert_redirected_to admin_categories_url
    end

    test "admin can destroy category" do
      sign_in @admin
      assert_difference("Category.count", -1) do
        delete admin_category_url(@category)
      end
      assert_redirected_to admin_categories_url
    end

    test "destroying category nullifies receipt category_id" do
      receipt = receipts(:one)
      receipt.update!(category: @category)
      sign_in @admin
      delete admin_category_url(@category)
      assert_nil receipt.reload.category_id
    end

    test "non-admin cannot access categories" do
      sign_in @user
      get admin_categories_url
      assert_redirected_to root_url
    end

    test "guest cannot access categories" do
      get admin_categories_url
      assert_redirected_to new_user_session_url
    end
  end
end
