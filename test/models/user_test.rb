require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "valid user is valid" do
    assert users(:one).valid?
  end

  test "username must be present" do
    u = users(:one)
    u.username = ""
    assert_not u.valid?
  end

  test "username must be unique" do
    u = User.new(
      username: users(:one).username,
      email: "unique@example.com",
      password: "password123"
    )
    assert_not u.valid?
    assert_includes u.errors[:username], "has already been taken"
  end

  test "username must be at least 2 characters" do
    u = users(:one)
    u.username = "a"
    assert_not u.valid?
  end

  test "admin role" do
    assert users(:admin_user).admin?
    assert_not users(:one).admin?
  end

  test "blocked defaults to false" do
    assert_not users(:one).blocked?
  end

  test "has_many receipts" do
    assert_respond_to users(:one), :receipts
  end

  test "find_for_database_authentication finds user by username" do
    found = User.find_for_database_authentication(username: "user_one")
    assert_equal users(:one), found
  end

  test "find_for_database_authentication is case-insensitive" do
    found = User.find_for_database_authentication(username: "USER_ONE")
    assert_equal users(:one), found
  end

  test "find_for_database_authentication returns nil for unknown username" do
    found = User.find_for_database_authentication(username: "nobody")
    assert_nil found
  end
end
